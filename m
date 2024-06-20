From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Thu, 20 Jun 2024 16:18:08 +0000
Message-ID: <315143.c2181079252@nixpkgs.nixlore.dev>
In-Reply-To: <315143@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#issuecomment-2181079252
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[catppuccin-gtk] [ERROR] - Something went wrong when building the theme:
Traceback (most recent call last):
  File "/build/source/build.py", line 16, in <module>
    execute_build(git_root, args)
  File "/build/source/sources/build/__init__.py", line 25, in execute_build
    apply_colloid_patches(colloid_tmp_dir, patch_dir)
  File "/build/source/sources/build/patches.py", line 28, in apply_colloid_patches
    subprocess.check_call(
  File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
```
This didn't happen on ofborg:
```
[catppuccin-gtk] [INFO] - Applying patches...
[catppuccin-gtk] [INFO] - Applying patch 'plank-dark.patch', located at 'sources/patches/colloid/plank-dark.patch'
[catppuccin-gtk] [INFO] - Applying patch 'plank-light.patch', located at 'sources/patches/colloid/plank-light.patch'
[catppuccin-gtk] [INFO] - Applying patch 'sass-palette-frappe.patch', located at 'sources/patches/colloid/sass-palette-frappe.patch'
[catppuccin-gtk] [INFO] - Applying patch 'sass-palette-mocha.patch', located at 'sources/patches/colloid/sass-palette-mocha.patch'
[catppuccin-gtk] [INFO] - Applying patch 'sass-palette-latte.patch', located at 'sources/patches/colloid/sass-palette-latte.patch'
[catppuccin-gtk] [INFO] - Applying patch 'sass-palette-macchiato.patch', located at 'sources/patches/colloid/sass-palette-macchiato.patch'
[catppuccin-gtk] [INFO] - Applying patch 'theme-func.patch', located at 'sources/patches/colloid/theme-func.patch'
[catppuccin-gtk] [INFO] - Patching finished.
[catppuccin-gtk] [INFO] - Building temp tweaks file
[catppuccin-gtk] [INFO] - Inserting gnome-shell imports
[catppuccin-gtk] [INFO] - Building main theme
[catppuccin-gtk] [INFO] - Build info:
    build_root: /nix/store/cm9yzv5q8vpfbzad8m1j7a4rk17a5kdw-catppuccin-gtk-1.0.3/share/themes
    src_root:   /build/source/.tmp/colloid-tmp-frappe/src
    theme_name: catppuccin
    flavor:     frappe
    accent:     blue
    size:       standard
    tweaks:     Tweaks(tweaks=[])
[catppuccin-gtk] [INFO] - Building into '/nix/store/cm9yzv5q8vpfbzad8m1j7a4rk17a5kdw-catppuccin-gtk-1.0.3/share/themes/catppuccin-frappe-blue-standard+default'...
[catppuccin-gtk] [INFO] - Main build complete
[catppuccin-gtk] [INFO] - Bundling assets...
[catppuccin-gtk] [INFO] - Asset bundling done
[catppuccin-gtk] [INFO] - Completed frappe with blue
[catppuccin-gtk] [INFO] - Done!
[catppuccin-gtk] [INFO] - 
[catppuccin-gtk] [INFO] - Built in 1.246s
```
