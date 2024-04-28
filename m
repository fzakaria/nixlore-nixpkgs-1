From: "WGUNDERWOOD" <WGUNDERWOOD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tex-fmt: init at 0.1.0
Date: Sun, 28 Apr 2024 17:54:50 +0000
Message-ID: <307295.rc1582259930@nixpkgs.nixlore.dev>
In-Reply-To: <307295.rc1582160956@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev> <307295.rc1582160956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295#discussion_r1582259930
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-FfBJV7zIdGZvEOlM37DGbbs4dvIlwmTWTenWn434dIY=";
> +  };
> +
> +  cargoHash = "sha256-4Vgzg7IpftUtqJK91qiW+pwe2SrMHtk4EgsAlk3f3Pk=";
> +
> +  meta = with lib; {
> +    description = "A LaTeX formatter written in Rust.";

Fixed in new commit
