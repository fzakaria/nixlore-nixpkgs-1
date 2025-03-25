From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xpra: html5 + systemd support
Date: Tue, 25 Mar 2025 00:16:07 +0000
Message-ID: <392598.rc2011090764@nixpkgs.nixlore.dev>
In-Reply-To: <392598.rc2011021552@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev> <392598.rc2011021552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598#discussion_r2011090764
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    python3
> +    uglify-js
> +  ];
> +
> +  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

No idea

BTW isn't it preInstall and postInstall?
