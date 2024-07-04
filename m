From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Thu, 04 Jul 2024 02:10:46 +0000
Message-ID: <317618.rc1664989467@nixpkgs.nixlore.dev>
In-Reply-To: <317618.rc1664842785@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.rc1664842785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1664989467
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "nipreps";
> +    repo = "nireports";
> +    rev = "refs/tags/${version}";

Well, it is a preference, but it has the advantage that we can fetch the source from the tag, even if there is a branch with the same name.
