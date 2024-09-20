From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tijolo 0.9.0 on Darwin
Date: Fri, 20 Sep 2024 17:29:42 +0000
Message-ID: <343310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343310
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On Darwin aarch64, `nix-build -A tijolo`
2. Observe the compilation error shown in the build log.

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gpy1cvriqgdcm7rpsmkhi15wnrn7nn52-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[32mDependencies[0m are satisfied
[32mBuilding:[0m gi-crystal
true
./bin/gi-crystal
[32minfo[0m - Starting at 2024-09-20 17:23:23 UTC, project dir: /private/tmp/nix-build-tijolo-0.9.0.drv-0/source
[32minfo[0m - Gi-Crystal version 0.22.2, built with Crystal 1.11.2.
[32minfo[0m - Generating bindings at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gi-crystal/src/auto
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/pango/src/bindings/pango/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/libadwaita/src/bindings/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/harfbuzz/src/bindings/harfbuzz/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gtk4/src/bindings/gdk/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gtk4/src/bindings/gsk/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gtk4/src/bindings/gtk/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/vte/src/bindings/vte/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gi-crystal/src/bindings/g_lib/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gi-crystal/src/bindings/g_object/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/lib/gi-crystal/src/bindings/gio/binding.yml
[32minfo[0m - Using binding config at /private/tmp/nix-build-tijolo-0.9.0.drv-0/source/src/bindings/gtksource/binding.yml
[32minfo[0m - Pango - No binding config found for cairo-1.0.
[33mwarn[0m - Pango - Boxed not working for enums <<< Repeated multiple times
[33mwarn[0m - g_hash_table_ref - Unknown conversion to crystal for GHash
[32minfo[0m - HarfBuzz - No binding config found for freetype2-2.0.
[33mwarn[0m - HarfBuzz - Interface constant not supported.
[32minfo[0m - Gio - No binding config found for GModule-2.0.
[33mwarn[0m - g_cancellable_connect - Callback without user_data!
[33mwarn[0m - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
[33mwarn[0m - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
[33mwarn[0m - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
[33mwarn[0m - Adw - Boxed not working for enums
[32minfo[0m - gtk_image_new_from_pixbuf - No binding config found for GdkPixbuf-2.0.
[32minfo[0m - gtk_snapshot_append_cairo - No binding config found for Graphene-1.0.
[33mwarn[0m - Gtk::BuildableParser padding field - Unknown conversion to crystal for fixed size array.
[33mwarn[0m - gsk_border_node_get_widths - Unknown conversion to crystal for fixed size array.
[32minfo[0m - Gdk - No binding config found for PangoCairo-1.0.
[33mwarn[0m - Gdk::TimeCoord axes field - Unknown conversion to crystal for fixed size array.
[33mwarn[0m - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
shards build --release -Dpreview_mt -Dpreview_mt -Dstrict_multi_assign -Duse_pcre2 -Dpreview_overload_order -s
[32mDependencies[0m are satisfied
[32mBuilding:[0m tijolo
Parse:                            
Parse:                             00:00:00.000054084 (   1.17MB)
Semantic (top level):             
Semantic (top level):              00:00:00.557230167 ( 419.66MB)
Semantic (new):                   
Semantic (new):                    00:00:00.006886000 ( 419.66MB)
Semantic (type declarations):     
Semantic (type declarations):      00:00:00.066139833 ( 451.66MB)
Semantic (abstract def check):    
Semantic (abstract def check):     00:00:00.012724417 ( 467.66MB)
Semantic (restrictions augmenter):
Semantic (restrictions augmenter): 00:00:00.021745875 ( 467.66MB)
Semantic (ivars initializers):    
Semantic (ivars initializers):     00:00:00.069280250 ( 499.66MB)
Semantic (cvars initializers):    
Semantic (cvars initializers):     00:00:00.043441750 ( 499.66MB)
Semantic (main):                  
[31mError[0m target tijolo failed to compile:
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[2mShowing last frame. Use --error-trace for full trace.[0m

In [4msrc/code_language.cr:46:18[0m

[2m 46 | [0m[1mmime = Gio.content_type_guess(file.to_s, contents[0, contents_size])[0m
                 [32;1m^-----------------[0m
[33;1mError: wrong number of arguments for 'Gio.content_type_guess' (given 2, expected 4)[0m

Overloads are:
 - Gio.content_type_guess(filename : ::String, data : Pointer(UInt8), data_size : UInt64, result_uncertain : Pointer(Bool))

make: *** [Makefile:6: all] Error 1
```
### Additional context

There is an update 0.9.0 -> 0.9.1 that may help with this.

### Notify maintainers

@sund3RRR

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343310
