From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Sun, 16 Mar 2025 17:19:10 +0000
Message-ID: <390400.rc1997665661@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1997665661
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
> @@ -41,41 +46,111 @@ let
> [...]
> +        in
> +        {
> +          hash = versions.${pname};
> +          inherit (value) desc;
> +          inherit pname;
> +        }
> +      )
> +    ) typeVariants);

I could see this being reduced into something like `concatMapAttrs` but otherwise this is well and good.
