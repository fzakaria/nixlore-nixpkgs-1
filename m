From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 02 Jul 2024 07:05:29 +0000
Message-ID: <320463.rc1661947627@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643889185@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643889185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1661947627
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

> It looks like there's a 1.0.6 and a 1.0.7 tag now (https://github.com/ndonfris/fish-lsp/tags). Is there anything I can do to help move this forward?

Thanks for you message, It's been almost a week I was testing in local my package do verify if every was working that I forgot I need one day to push my change.
I update my package for 1.0.7
