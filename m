From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sat, 25 Jan 2025 20:04:42 +0000
Message-ID: <374944.rc1929602206@nixpkgs.nixlore.dev>
In-Reply-To: <374944.rc1929588828@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.rc1929588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1929602206
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,91 +20,50 @@ let
> [...]
> +    inherit
> +      sources
> +      source
> +      pname
> +      version
> +      meta
> +      ;
> +  }

@pmarreck would you be interested in working with me on a follow-on PR to add Windows support? cursor.com publishes a windows release that we could adapt. 

It's enough work that it should get its own PR as well as its own specific build instructions under this.
