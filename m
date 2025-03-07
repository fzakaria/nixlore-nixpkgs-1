From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Fri, 07 Mar 2025 23:32:08 +0000
Message-ID: <387962.rc1985841716@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.b0ddacd1e893@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.b0ddacd1e893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1985841716
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  pythonRelaxDeps = [ "antlr4-python3-runtime" ];
> +
> +  pythonImportsCheck = [ "atopile" ];
> +
> +  meta = {
> +    description = "Design circuit boards with code";
> +    homepage = "https://aiopg.readthedocs.io/";

add `downloadPage` link to github, add `changelog`
