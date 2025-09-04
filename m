From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Thu, 04 Sep 2025 16:28:08 +0000
Message-ID: <415884.c3254522757@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3254522757
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@normalcea any chance you can help me with the image loading being broken? Error example (a lot of these are spammed for each image this is being attempted to load) (wrapped at 80 characters):
```
(bazaar:79288): BAZAAR::ASYNC-TEXTURE-WARNING **: 18:25:00.740: Loading
file:///var/lib/flatpak/appstream/flathub/x86_64/active/icons/flatpak/128x128/io.github.dvlv.boxbuddyrs.png
failed: Loader process exited early with status '159'Command:
 "bwrap" "--unshare-all" "--die-with-parent" "--chdir" "/" "--ro-bind" "/usr"
 "/usr" "--dev" "/dev" "--ro-bind-try" "/etc/ld.so.cache" "/etc/ld.so.cache"
 "--tmpfs" "/tmp-home" "--setenv" "HOME" "/tmp-home" "--tmpfs" "/tmp-run"
 "--setenv" "XDG_RUNTIME_DIR" "/tmp-run" "--ro-bind" "/lib64" "/lib64"
 "--ro-bind"
 "/nix/store/swf803nxydxf0ccw1waf3mb2m0cmfvki-glycin-loaders-1.2.3/libexec/glycin-loaders/1+/glycin-image-rs"
 "/nix/store/swf803nxydxf0ccw1waf3mb2m0cmfvki-glycin-loaders-1.2.3/libexec/glycin-loaders/1+/glycin-image-rs"
 "--seccomp" "155"
 "/nix/store/swf803nxydxf0ccw1waf3mb2m0cmfvki-glycin-loaders-1.2.3/libexec/glycin-loaders/1+/glycin-image-rs".
 Retrying in 5 seconds. This will be the last retry, after which this texture
 will remain invalid
```
