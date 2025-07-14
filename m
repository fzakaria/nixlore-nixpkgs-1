From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 15:24:39 +0000
Message-ID: <424639.rc2205210124@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205210124
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

> Running nix-build -A n8n from the root of the repo, it passed after a while.
> Then used nixpkgs-review pr 425104 and posted the result.
> I ran n8n from ./result/bin/n8n and it opened fine.

> Ran nix-build --attr pkgs.n8n.passthru.tests and all tests seem to have passed.

Those are all great, good job!
