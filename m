From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gtkd: clean-up and 3.10.0 -> 3.11.0, tilix: fix build
Date: Sun, 15 Jun 2025 13:11:56 +0000
Message-ID: <415071.c2973825224@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071#issuecomment-2973825224
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415071`
Commit: `f1ca30c2dab26c6661ef19d440dd89a1b88d70f4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tilix

  :white_check_mark: 1 package built:

- gtkd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tilix

  :white_check_mark: 1 package built:

- gtkd

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- gtkd

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gtkd

---

Error logs: `x86_64-linux`

tilix
<pre>/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/gtk/c/types.d(114,1):        alias `gtk.c.types.Align`
/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/vte/c/types.d(56,1):        alias `vte.c.types.Align`
../source/gx/tilix/prefeditor/prefdialog.d(1604,32): Error: `Align` matches conflicting symbols:
/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/gtk/c/types.d(114,1):        alias `gtk.c.types.Align`
/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/vte/c/types.d(56,1):        alias `vte.c.types.Align`
../source/gx/tilix/prefeditor/prefdialog.d(1656,24): Error: `Align` matches conflicting symbols:
/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/gtk/c/types.d(114,1):        alias `gtk.c.types.Align`
/nix/store/kgncay5y0p35dn31v6qmj9qhrcc5dsj0-gtkd-3.11.0/include/d/gtkd-3/vte/c/types.d(56,1):        alias `vte.c.types.Align`
[27/171] Compiling D object tilix.p/source_gx_gtk_vte.d.o
[28/171] Compiling D object tilix.p/source_gx_gtk_x11.d.o
[29/171] Compiling D object tilix.p/source_gx_tilix_bookmark_bmtreeview.d.o
[30/171] Compiling D object tilix.p/source_gx_tilix_prefeditor_common.d.o
[31/171] Compiling D object tilix.p/source_gx_tilix_bookmark_bmeditor.d.o
[32/171] Compiling D object tilix.p/source_gx_tilix_prefeditor_titleeditor.d.o
[33/171] Compiling D object tilix.p/source_gx_tilix_prefeditor_advdialog.d.o
[34/171] Compiling D object tilix.p/source_gx_gtk_util.d.o
[35/171] Compiling D object tilix.p/source_gx_tilix_terminal_activeprocess.d.o
[36/171] Compiling D object tilix.p/source_gx_tilix_prefeditor_profileeditor.d.o
[37/171] Compiling D object tilix.p/source_gx_tilix_bookmark_manager.d.o
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-linux`

tilix
<pre>[34/171] Compiling D object tilix_test.p/source_gx_tilix_bookmark_bmeditor.d.o
[35/171] Compiling D object tilix_test.p/source_gx_gtk_resource.d.o
[36/171] Compiling D object tilix_test.p/source_gx_gtk_color.d.o
[37/171] Compiling D object tilix.p/source_gx_gtk_x11.d.o
[38/171] Compiling D object tilix.p/source_gx_gtk_vte.d.o
[39/171] Compiling D object tilix.p/source_gx_gtk_resource.d.o
[40/171] Compiling D object tilix.p/source_gx_gtk_cairo.d.o
[41/171] Compiling D object tilix_test.p/source_gx_tilix_prefeditor_profileeditor.d.o
[42/171] Compiling D object tilix_test.p/source_gx_gtk_cairo.d.o
[43/171] Compiling D object tilix_test.p/source_gx_tilix_terminal_monitor.d.o
[44/171] Compiling D object tilix_test.p/source_gx_tilix_terminal_password.d.o
[45/171] Compiling D object tilix.p/source_gx_gtk_color.d.o
[46/171] Compiling D object tilix_test.p/source_gx_tilix_application.d.o
[47/171] Compiling D object tilix_test.p/source_gx_gtk_util.d.o
[48/171] Compiling D object tilix_test.p/source_gx_tilix_colorschemes.d.o
[49/171] Compiling D object tilix.p/source_gx_gtk_util.d.o
[50/171] Compiling D object tilix_test.p/source_gx_tilix_bookmark_manager.d.o
[51/171] Compiling D object tilix_test.p/source_gx_tilix_appwindow.d.o
[52/171] Compiling D object tilix_test.p/source_gx_tilix_cmdparams.d.o
ninja: build stopped: subcommand failed.</pre>
