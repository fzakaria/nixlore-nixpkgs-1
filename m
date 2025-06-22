From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Sun, 22 Jun 2025 16:08:39 +0000
Message-ID: <419020.rc2160392229@nixpkgs.nixlore.dev>
In-Reply-To: <419020.rc2160384802@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.rc2160384802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2160392229
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +        lib.makeLibraryPath [
> +          pkgs.wayland
> +          pkgs.libxkbcommon
> +          pkgs.libGL
> +        ]
> +      }
> +  '';
> +

Thanks, added
```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 2.2.1 in the output of the command /nix/store/hkaw45xz71l7sb7vprs9354zd8c72j6g-oklch-color-picker-2.2.1/bin/oklch-color-picker --version
oklch-color-picker 2.2.1
Finished versionCheckPhase
```
