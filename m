From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 19 Jan 2025 18:37:54 +0000
Message-ID: <374944.rc1921609772@nixpkgs.nixlore.dev>
In-Reply-To: <374944.rc1921589234@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.rc1921589234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1921609772
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/darwin.nix b/pkgs/by-name/co/code-cursor/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  inherit pname version meta;
> +
> +  src = source;
> +  nativeBuildInputs = [ undmg ];
> +  dontFixup = true;

Done. Thank you.
