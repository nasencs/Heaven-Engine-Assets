// Shared Erect / Nightmare health balance for vanilla week songs:
// - Erect: opponent notes drain 0.015 HP (floored at 0.05), player recovery at 0.80x.
// - Nightmare: opponent notes drain 0.025 HP (floored at 0.05), player recovery at 0.65x.

fn opp_drain_for(d) {
    if d == "erect" { return 0.015; }
    if d == "nightmare" { return 0.025; }
    0.0
}

fn recovery_mult_for(d) {
    if d == "erect" { return 0.80; }
    if d == "nightmare" { return 0.65; }
    1.0
}

fn apply_opp_drain() {
    let drain = opp_drain_for(diff());
    if drain <= 0.0 { return; }
    let cur = hp();
    if cur > 0.05 {
        let next = cur - drain;
        if next < 0.05 { next = 0.05; }
        set_hp(next);
    }
}

fn apply_hit_recovery(health_change) {
    if health_change <= 0.0 { return; }
    let mult = recovery_mult_for(diff());
    if mult < 1.0 {
        add_hp(health_change * (mult - 1.0));
    }
}

fn apply_hold_recovery(holds) {
    if holds <= 0.0 { return; }
    let mult = recovery_mult_for(diff());
    if mult < 1.0 {
        // Matches HEALTH_HOLD_BONUS_PER_SECOND (6% of 2.0 = 0.12 HP/s) in PlayState.
        add_hp(-0.12 * holds * dt() * (1.0 - mult));
    }
}
