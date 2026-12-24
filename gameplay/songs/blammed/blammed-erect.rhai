// Erect / Nightmare health drain and slower recovery.

fn on_opp_hit(ev) {
    if ev.canceled { return; }
    import "gameplay/erect_health" as eh;
    eh::apply_opp_drain();
}

fn on_hit(ev) {
    if ev.canceled { return; }
    import "gameplay/erect_health" as eh;
    eh::apply_hit_recovery(ev.health_change);
}

fn on_update() {
    if paused() || in_cutscene() || hp() >= 2.0 { return; }
    let holds = 0.0;
    for n in notes() {
        if n.is_player && n.holding {
            holds += 1.0;
        }
    }
    if holds > 0.0 {
        import "gameplay/erect_health" as eh;
        eh::apply_hold_recovery(holds);
    }
}
