From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc: init at 2024-08-15
Date: Wed, 28 Aug 2024 19:17:25 +0000
Message-ID: <337985.rc1735176265@nixpkgs.nixlore.dev>
In-Reply-To: <337985.patch.216ca848c791@nixpkgs.nixlore.dev>
References: <337985@nixpkgs.nixlore.dev> <337985.patch.216ca848c791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337985#discussion_r1735176265
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "n-t-roff";
> +    rev = "e029bc0fb5fa29da1fd23b04fa2a97039a96d2ba";
> +    hash = "sha256-JQY+ixHL+TpP4YRpgB9GP4jO5+PBMS/v5Ad3Ux0+yuQ=";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  nativeBuildInputs = [ yacc ];

```suggestion
  nativeBuildInputs = [ bison ];
```
It should probably be bison (GNU yacc) instead of yacc.
