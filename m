From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift-ls: init at 0.2.1
Date: Mon, 09 Sep 2024 15:03:57 +0000
Message-ID: <340767.rc1750438527@nixpkgs.nixlore.dev>
In-Reply-To: <340767.patch.6162e8b74cba@nixpkgs.nixlore.dev>
References: <340767@nixpkgs.nixlore.dev> <340767.patch.6162e8b74cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340767#discussion_r1750438527
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "thrift-ls";
> +    rev = "v${version}";
> +    hash = "sha256-ywrb1pOpqHnVhb9MA2cgkF5croA9iqtvLxvVmeloOpE=";
> +  };
> +
> +  vendorHash = "sha256-YoZ2dku84065Ygh9XU6dOwmCkuwX0r8a0Oo8c1HPsS4=";
> +
> +  doCheck = false;

@ThanePatrol did not add this in https://github.com/NixOS/nixpkgs/pull/340773

Is it needed? If so, could you add a brief comment why the tests fail?
