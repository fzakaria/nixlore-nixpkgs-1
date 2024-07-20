From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Sat, 20 Jul 2024 16:08:56 +0000
Message-ID: <326978.rc1685482640@nixpkgs.nixlore.dev>
In-Reply-To: <326978.rc1684111737@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.rc1684111737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685482640
X-GitHub-Login: Sigmanificient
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

There are tag, but not for the 0.3.0 version, will ask to add one
