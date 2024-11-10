From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add shellstorm qt
Date: Sun, 10 Nov 2024 19:44:02 +0000
Message-ID: <330121.rc1835768075@nixpkgs.nixlore.dev>
In-Reply-To: <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev> <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121#discussion_r1835768075
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildPhase = ''
> +    cmake --build . --config Release
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./shellstorm-qt $out/bin/
> +  '';

Missing meta attribute.
