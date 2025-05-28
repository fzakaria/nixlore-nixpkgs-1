From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cucumber: 9.2.0 -> 9.2.1
Date: Wed, 28 May 2025 00:57:03 +0000
Message-ID: <410161.rc2110633454@nixpkgs.nixlore.dev>
In-Reply-To: <410161.patch.779f8185acdc@nixpkgs.nixlore.dev>
References: <410161@nixpkgs.nixlore.dev> <410161.patch.779f8185acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410161#discussion_r2110633454
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cucumber/package.nix b/pkgs/by-name/cu/cucumber/package.nix
> @@ -4,12 +4,12 @@
> [...]
> -bundlerApp {
> +bundlerApp rec {
>    pname = "cucumber";
>    gemdir = ./.;
>    exes = [ "cucumber" ];
>  
> -  passthru.updateScript = bundlerUpdateScript "cucumber";
> +  passthru.updateScript = bundlerUpdateScript pname;

please revert this change
