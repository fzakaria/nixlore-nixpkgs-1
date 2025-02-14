From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feluda: init at 1.3.0
Date: Fri, 14 Feb 2025 23:15:42 +0000
Message-ID: <382154.rc1956830284@nixpkgs.nixlore.dev>
In-Reply-To: <382154.rc1956791843@nixpkgs.nixlore.dev>
References: <382154@nixpkgs.nixlore.dev> <382154.rc1956791843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382154#discussion_r1956830284
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feluda/package.nix b/pkgs/by-name/fe/feluda/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "98fd4a640cec620dee85c595ec1376949bb025e5";
> +    sha256 = "q1IzSTnIczG+yJgPtzd9xoylNO1PvdxZk97KVmZ4Fqw=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

@transgirllucy why did you mark this as resolved?
