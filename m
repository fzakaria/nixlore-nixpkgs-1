From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 26 Jan 2025 04:05:13 +0000
Message-ID: <374944.rc1929654138@nixpkgs.nixlore.dev>
In-Reply-To: <374944.rc1929588828@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.rc1929588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1929654138
X-GitHub-Login: pmarreck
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

If I had any interest in supporting Windows other than simple changes that **might** make things easier on it, I'd volunteer... but thank you for asking!
