From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: init at 5.7.4
Date: Thu, 26 Sep 2024 15:03:24 +0000
Message-ID: <344667.rc1777278768@nixpkgs.nixlore.dev>
In-Reply-To: <344667.rc1777192441@nixpkgs.nixlore.dev>
References: <344667@nixpkgs.nixlore.dev> <344667.rc1777192441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344667#discussion_r1777278768
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pname = "amiberry";
> +  version = "5.7.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "BlitterStudio";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-EOoVJYefX2pQ2Zz9bLD1RS47u/+7ZWTMwZYha0juF64=";

I swear I had changed it to `hash =`. I must have messed up with undo and some copy pasta. Good catch!
