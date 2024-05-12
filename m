From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodeinfo: init at 0.3.2
Date: Sun, 12 May 2024 21:50:25 +0000
Message-ID: <307090.rc1597721638@nixpkgs.nixlore.dev>
In-Reply-To: <307090.rc1597677791@nixpkgs.nixlore.dev>
References: <307090@nixpkgs.nixlore.dev> <307090.rc1597677791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307090#discussion_r1597721638
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "thefederationinfo";
> +    repo = "nodeinfo-go";
> +    rev = "v${version}";
> +    hash = "${hash}";
> +  };
> +
> +  tags = "extension";

enable the "extension" feature
