From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Fri, 19 Jul 2024 09:27:49 +0000
Message-ID: <326978.rc1684111737@nixpkgs.nixlore.dev>
In-Reply-To: <326978.patch.72a0348acbb6@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.patch.72a0348acbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1684111737
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strpdatetime/default.nix b/pkgs/development/python-modules/strpdatetime/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "strpdatetime";
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "RhetTbull";
> +    repo = "strpdatetime";
> +    rev = "121d8ef1b3d7c4dcfe012da94810fe83d869d748";

Please ask upstream to add a tag.
