From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-pass: init at 23.1.2
Date: Sat, 25 Nov 2023 16:12:05 +0000
Message-ID: <269769.rc1405158729@nixpkgs.nixlore.dev>
In-Reply-To: <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
References: <269769@nixpkgs.nixlore.dev> <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269769#discussion_r1405158729
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/wofi-pass.nix b/pkgs/tools/security/pass/wofi-pass.nix
> @@ -0,0 +1,65 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a wofi-pass $out/bin/wofi-pass
> +
> +    mkdir -p $out/share/doc/wofi-pass/
> +    cp -a wofi-pass.conf $out/share/doc/wofi-pass/config.example

same, use `install`.
