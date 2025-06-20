From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Fri, 20 Jun 2025 18:00:24 +0000
Message-ID: <418335.c2992406218@nixpkgs.nixlore.dev>
In-Reply-To: <418335@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#issuecomment-2992406218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./result/bin/gaphor self-test
gaphor.settings WARNING Settings schema not found and settings won’t be saved. Ras`.
gaphor.ui.selftest INFO System information:

        Gaphor version:         3.1.0
        Operating System:       Linux (6.14.8-asahi, aarch64)
        Display:                GdkWaylandDisplay
        Python version:         3.13.4
        GTK version:            4.18.5
        Adwaita version:        1.7.3
        GtkSourceView version:  5.16.0
        Cairo version:          1.18.2
        Pango version:          1.56.3
        PyGObject version:      3.50.0
        Pycairo version:        1.27.0

gaphor.ui.selftest INFO Schema org.gtk.gtk4.Settings.FileChooser found
gaphor.ui.selftest INFO Schema org.gaphor.Gaphor found
gaphor.storage.load INFO Read 28 elements from file
gaphor.ui.selftest INFO All tests have been completed in 0.5s
gaphor.ui.selftest INFO test_library_versions: passed
gaphor.ui.selftest INFO test_gsettings_schemas: passed
gaphor.ui.selftest INFO test_new_session: passed
gaphor.ui.selftest INFO test_auto_layout: passed
```

The UI self-test discovers the schema fine because of the wrapped XDG_DATA_DIRS but the application seemingly does not. Testing by trying to change the color scheme of the app's preferences has no effect on my GNOME.
