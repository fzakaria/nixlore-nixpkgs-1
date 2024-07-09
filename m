From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: copy `shared/` directory into ODIN_ROOT
Date: Tue, 09 Jul 2024 17:51:41 +0000
Message-ID: <325877.rc1670942609@nixpkgs.nixlore.dev>
In-Reply-To: <325877.patch.9ce24ad5fd5b@nixpkgs.nixlore.dev>
References: <325877@nixpkgs.nixlore.dev> <325877.patch.9ce24ad5fd5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325877#discussion_r1670942609
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -1,13 +1,12 @@
> [...]
> -  libiconv,
> -  llvmPackages,
> -  MacOSX-SDK,
> -  makeBinaryWrapper,
> -  nix-update-script,
> -  Security,
> -  which,
> +{ fetchFromGitHub

This is not right. Use nixfmt RFC.
