From: "TrudeEH" <TrudeEH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes at start
Date: Tue, 15 Oct 2024 18:27:05 +0000
Message-ID: <345706.c2414724227@nixpkgs.nixlore.dev>
In-Reply-To: <345706@nixpkgs.nixlore.dev>
References: <345706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345706#issuecomment-2414724227
X-GitHub-Login: TrudeEH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam also crashes for me...

```
steamwebhelper.sh[829938]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/trude/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
10/15 19:23:12 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(829842)
steamwebhelper.sh[829938]: CEF sandbox already disabled
steamwebhelper.sh[829938]: Starting steamwebhelper with Sniper steam runtime at /home/trude/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
assert_20241015192312_8.dmp[829989]: Uploading dump (out-of-process)
/tmp/dumps/assert_20241015192312_8.dmp
```

And, `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
 ```
