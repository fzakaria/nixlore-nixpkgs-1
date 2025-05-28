From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcode-install: update gems to latest versions.
Date: Wed, 28 May 2025 00:55:57 +0000
Message-ID: <410542.rc2110632416@nixpkgs.nixlore.dev>
In-Reply-To: <410542.patch.122b29910699@nixpkgs.nixlore.dev>
References: <410542@nixpkgs.nixlore.dev> <410542.patch.122b29910699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410542#discussion_r2110632416
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcode-install/package.nix b/pkgs/by-name/xc/xcode-install/package.nix
> @@ -4,12 +4,12 @@
> [...]
> -bundlerApp {
> +bundlerApp rec {
>    pname = "xcode-install";
>    gemdir = ./.;
>    exes = [ "xcversion" ];
>  
> -  passthru.updateScript = bundlerUpdateScript "xcode-install";
> +  passthru.updateScript = bundlerUpdateScript pname;

Please revert this change
