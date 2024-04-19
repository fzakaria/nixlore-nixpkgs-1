From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Fri, 19 Apr 2024 17:30:30 +0000
Message-ID: <305316.rc1572699044@nixpkgs.nixlore.dev>
In-Reply-To: <305316.rc1572571735@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.rc1572571735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1572699044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -1,106 +1,120 @@
> [...]
> +      changelog = "https://github.com/xonsh/xonsh/raw/${argset.version}/CHANGELOG.rst";
> +      license = with lib.licenses; [ bsd3 ];
> +      maintainers = with lib.maintainers; [ AndersonTorres ];
> +    };
>    };
> -}
> +in
> +python3.pkgs.buildPythonApplication argset

I am using an explicitly self-referent set; in other words, a rec without rec.
