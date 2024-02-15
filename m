From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Thu, 15 Feb 2024 16:10:17 +0000
Message-ID: <266260.c1946433212@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1946433212
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might have the same issue here

```
...
steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
run.sh[1806]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[1806]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
...
/nix/store/7qswbfvij5gldmg1mn4zxxfvjhnygrar-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/7qswbfvij5gldmg1mn4zxxfvjhnygrar-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so`
...
```
I installed it with configuration.nix, not with home manager.
And I'm also on a Wayland only system but it's Hyprland not sway.

Didn't enable hardware.opengl but that should definitely be set automatically if it's required
