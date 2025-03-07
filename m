From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minbrowser: init at 1.34.1
Date: Fri, 07 Mar 2025 14:04:26 +0000
Message-ID: <387603.rc1985114698@nixpkgs.nixlore.dev>
In-Reply-To: <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev> <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603#discussion_r1985114698
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    stdenv.cc.cc.lib # libgcc_s.so
> +  ];
> +
> +  unpackPhase = "dpkg-deb -x $src $out";
> +
> +  meta = with lib; {
> +    description = "A fast, minimal browser that protects your privacy";
> +    homepage = "https://github.com/minbrowser/min";

add changelog
