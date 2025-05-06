From: "stas-badzi" <stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] doas-keepenv: init at 1.0
Date: Tue, 06 May 2025 18:39:35 +0000
Message-ID: <404690.rc2076053323@nixpkgs.nixlore.dev>
In-Reply-To: <404690.rc2076011430@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev> <404690.rc2076011430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690#discussion_r2076053323
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/ $out/share/licenses/doas-keepenv $out/share/doc/doas-keepenv
> +    install -m 755 doas-keepenv $out/bin
> +    install -Dm644 LICENSE $out/share/licenses/doas-keepenv
> +    install -Dm644 README.md $out/share/doc/doas-keepenv

should'nt these files be put somewhere in the filesystem?
