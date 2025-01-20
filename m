From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 19:29:07 +0000
Message-ID: <366043.rc1922788939@nixpkgs.nixlore.dev>
In-Reply-To: <366043.rc1916958491@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.rc1916958491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922788939
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,89 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +
> +  pnpm,

pnpm_10 works, so I am just using that. I do have it explicitly marked now.
