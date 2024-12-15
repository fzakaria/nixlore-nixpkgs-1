From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangara-companion: init at 0.4.3
Date: Sun, 15 Dec 2024 23:41:17 +0000
Message-ID: <365308.rc1885949996@nixpkgs.nixlore.dev>
In-Reply-To: <365308.patch.4bda7a6e1763@nixpkgs.nixlore.dev>
References: <365308@nixpkgs.nixlore.dev> <365308.patch.4bda7a6e1763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365308#discussion_r1885949996
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangara-companion/package.nix b/pkgs/by-name/ta/tangara-companion/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    })
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 $src/data/assets/icon.svg $out/share/icons/hicolor/scalable/apps/tangara-companion.svg
> +  '';
> +
> +  meta = with lib; {

#208242 with lib deprecated
