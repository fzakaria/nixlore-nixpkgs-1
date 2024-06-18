From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 18 Jun 2024 06:47:41 +0000
Message-ID: <320463.rc1643914959@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643889185@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643889185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1643914959
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  fetchYarnDeps,
> +  fixup-yarn-lock,
> +  fetchFromGitHub,
> +  yarn,
> +  fish,
> +  nodejs,
> +}: let
> +  version = "1.0.6";

Oh no ! 

I will ask the author of `fish-lsp` to tag the latest commit with `v1.0.6`, if the author don't want to tag, I will put like I did originally the commit id.

So this PR can wait maybe a day or two before the author respond.
