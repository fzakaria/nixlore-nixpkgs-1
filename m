From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-forecast: 0.3.0 -> 0.4.0
Date: Mon, 12 May 2025 00:08:21 +0000
Message-ID: <406289.rc2083659254@nixpkgs.nixlore.dev>
In-Reply-To: <406289.patch.829ec2424a61@nixpkgs.nixlore.dev>
References: <406289@nixpkgs.nixlore.dev> <406289.patch.829ec2424a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406289#discussion_r2083659254
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
> @@ -11,17 +11,17 @@
> [...]
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-n5LKfHBmua8iridnHY0C6ayjREwnqQpDI75+Ips4aNc=";
> +  cargoHash = "sha256-FQph9QOc0JrVjdilUxjRc77/obICK7fgzcDuqAoE2cs=";
>  
>    nativeBuildInputs = [
>      installShellFiles

can we re-enable the versionCheckHook in this version?
