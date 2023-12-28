From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] approxmc: init at 4.1.23
Date: Thu, 28 Dec 2023 22:40:15 +0000
Message-ID: <277278.rc1437908345@nixpkgs.nixlore.dev>
In-Reply-To: <277278.patch.7bb105660566@nixpkgs.nixlore.dev>
References: <277278@nixpkgs.nixlore.dev> <277278.patch.7bb105660566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277278#discussion_r1437908345
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvain-community/package.nix b/pkgs/by-name/lo/louvain-community/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "louvain-community";
> +    rev = "8cc5382d4844af127b1c1257373740d7e6b76f1e";
> +    hash = "sha256-0i3wrDdOyleOPv5iVO1YzPfTPnIdljLabCvl3SYEQOs=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {

set `platforms` here as well
