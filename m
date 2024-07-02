From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 02 Jul 2024 01:45:55 +0000
Message-ID: <320463.rc1661710164@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643867263@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643867263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1661710164
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,85 @@
> +{

@gungun974 this is explained in the corresponding [readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). TLDR (afaict from reading the document) the reasons include: (1) an avoidance of modifying the massive all-packages.nix and (2) and more standardized location of packages. Personally, I'm a big fan :). I always dread opening all-packages.nix because it's so big.
