From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftms: init at 0-unstable-2025-02-14
Date: Sat, 15 Mar 2025 09:54:37 +0000
Message-ID: <382059.rc1996705311@nixpkgs.nixlore.dev>
In-Reply-To: <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev> <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059#discussion_r1996705311
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "c06fb29e9bd8d7cdd441c9d8e4ff05af0c0ed229";
> +    sha256 = "sha256-ig7L0/DOcTpKiODbWGfYMmLjlXgb4Am5sPQzf/Eo1hY=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    gnumake
> +    gcc

```suggestion
```
These should be available by default. Did it not build without referencing them here?
