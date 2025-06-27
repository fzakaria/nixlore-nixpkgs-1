From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 27 Jun 2025 08:11:40 +0000
Message-ID: <420437.rc2171158961@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.13743dda295e@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.13743dda295e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2171158961
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frictionless/default.nix b/pkgs/development/python-modules/frictionless/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +  pname = "frictionless";
> +  version = "5.18.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "frictionlessdata";
> +    repo = "frictionless-py";
> +    rev = "v${version}";

Same.
