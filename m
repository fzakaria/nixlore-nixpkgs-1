From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {equicord, equibop}: init
Date: Sun, 20 Oct 2024 21:57:26 +0000
Message-ID: <349863.rc1807951698@nixpkgs.nixlore.dev>
In-Reply-To: <349863.patch.c6df108b6a1a@nixpkgs.nixlore.dev>
References: <349863@nixpkgs.nixlore.dev> <349863.patch.c6df108b6a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349863#discussion_r1807951698
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "Equicord";
> +    rev = "440b68ea82b6fd44bf5ec70b759a0207ee9f4ca7";
> +    hash = "sha256-9GIw8g2HZ6/5Lb4gtDyuBqZWi5YK5Uz0lo+u+LrIZwI=";
> +  };
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname src;
> +    hash = "sha256-V+KY1RWxe3k69cj17IK39tM2BR0FPSgtTjC3GtUiZss=";

Same here
