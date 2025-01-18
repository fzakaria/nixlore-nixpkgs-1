From: "CrazyWolf13" <CrazyWolf13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: Unable to start on amd64
Date: Sat, 18 Jan 2025 07:36:31 +0000
Message-ID: <374645.c2599594862@nixpkgs.nixlore.dev>
In-Reply-To: <374645@nixpkgs.nixlore.dev>
References: <374645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374645#issuecomment-2599594862
X-GitHub-Login: CrazyWolf13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cything  Thanks, here you go:
```
❯❯ protonvpn-app --gtk-debug=actions
2025-01-18T07:34:45.579075+00:00 | proton.vpn.core.connection:461 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2025-01-18T07:34:45.579928+00:00 | proton.vpn.app.gtk.app:57 | INFO | APP:PROCESS_START | self=<app.App object at 0x7fd3a8b2a200 (proton+vpn+app+gtk+app+App at 0x3f2f41d0)>
Gtk-Message: 08:34:45.602: menutracker: action win.quit missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.logout missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.report missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.release_notes missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.settings missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.about missing from the start
Gtk-Message: 08:34:45.602: menutracker: action win.logout added
Gtk-Message: 08:34:45.602: menutracker: action win.logout can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.logout is enabled
Gtk-Message: 08:34:45.602: menutracker: action win.report added
Gtk-Message: 08:34:45.602: menutracker: action win.report can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.report is enabled
Gtk-Message: 08:34:45.602: menutracker: action win.quit added
Gtk-Message: 08:34:45.602: menutracker: action win.quit can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.quit is enabled
Gtk-Message: 08:34:45.602: menutracker: action win.about added
Gtk-Message: 08:34:45.602: menutracker: action win.about can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.about is enabled
Gtk-Message: 08:34:45.602: menutracker: action win.settings added
Gtk-Message: 08:34:45.602: menutracker: action win.settings can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.settings is enabled
Gtk-Message: 08:34:45.602: menutracker: action win.release_notes added
Gtk-Message: 08:34:45.602: menutracker: action win.release_notes can be activated
Gtk-Message: 08:34:45.602: menutracker: action win.release_notes is enabled
2025-01-18T07:34:45.615484+00:00 | proton.vpn.core.refresher.vpn_data_refresher:167 | INFO | APP.VPN_DATA_REFRESHER:ENABLE | VPN data refresher service enabled.
2025-01-18T07:34:45.615555+00:00 | proton.vpn.core.refresher.vpn_data_refresher:175 | INFO | Next client config refresh scheduled in 0:00:00
2025-01-18T07:34:45.615585+00:00 | proton.vpn.core.refresher.vpn_data_refresher:184 | INFO | Next server list refresh scheduled in 0:00:00
2025-01-18T07:34:45.616276+00:00 | proton.vpn.core.refresher.vpn_data_refresher:193 | INFO | Next certificate refresh scheduled in 4 days, 19:41:51.383740
2025-01-18T07:34:45.616308+00:00 | proton.vpn.core.refresher.vpn_data_refresher:202 | INFO | Next feature flags refresh scheduled in 0:00:00
2025-01-18T07:34:45.616395+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/vpn/v2/clientconfig'
2025-01-18T07:34:45.616565+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/vpn/v1/logicals?SecureCoreFilter=all'
2025-01-18T07:34:45.616610+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/feature/v2/frontend'
2025-01-18T07:34:45.626330+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:94 | INFO | VPN reconnector enabled.
2025-01-18T07:34:45.696120+00:00 | proton.vpn.app.gtk.controller:147 | INFO | APP.STARTUP:STARTUP_ACTIONS | Running startup actions
2025-01-18T07:34:45.696202+00:00 | proton.vpn.app.gtk.widgets.vpn.vpn_widget:214 | INFO | APP.VPN:WIDGET_READY | VPN widget is ready (load time: 0.08 seconds)
2025-01-18T07:34:45.697682+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:174 | INFO | Network connectivity was detected.

(.protonvpn-app-wrapped:6047): Gtk-CRITICAL **: 08:34:45.798: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
2025-01-18T07:34:45.828859+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/vpn/v2/clientconfig'
2025-01-18T07:34:45.829252+00:00 | proton.vpn.core.refresher.client_config_refresher:67 | INFO | Next client config refresh scheduled in 3:39:35.670769
2025-01-18T07:34:45.948530+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/feature/v2/frontend'
2025-01-18T07:34:45.949233+00:00 | proton.vpn.core.refresher.feature_flags_refresher:66 | INFO | Next feature flag refresh scheduled in 1:54:36.678608
2025-01-18T07:34:46.820808+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/vpn/v1/logicals?SecureCoreFilter=all'
2025-01-18T07:34:46.981418+00:00 | proton.vpn.core.refresher.server_list_refresher:76 | INFO | Next server list refresh scheduled in 0:16:16.540939
2025-01-18T07:34:47.055551+00:00 | proton.vpn.app.gtk.widgets.vpn.serverlist.serverlist:133 | INFO | Full server list widget update completed in 0.07 seconds.
```
