From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Wed, 03 Jan 2024 21:45:34 +0000
Message-ID: <277966.rc1440988978@nixpkgs.nixlore.dev>
In-Reply-To: <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1440988978
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "dc3dd";
> +  version = "7.3.1";
> +
> +  src = fetchzip {
> +    url = "mirror://sourceforge/dc3dd/dc3dd-${finalAttrs.version}.zip";
> +    hash = "sha256-SYDoqGlsROHX1a0jJX11F+yp6CeFK+tZbYOOnScC6Ig=";
> +  };
> +

Extra hint:
```suggestion

  outputs = [ "out" "man" ];

```
