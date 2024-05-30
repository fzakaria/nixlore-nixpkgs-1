From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: init at 0.8.9
Date: Thu, 30 May 2024 20:47:43 +0000
Message-ID: <315966.rc1621412427@nixpkgs.nixlore.dev>
In-Reply-To: <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev> <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966#discussion_r1621412427
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +      install -m755 -D hterm $out/bin/hterm
> +      runHook postInstall
> +    '';
> +
> +    desktopItems = [ "desktop/hterm.desktop" "desktop/hterm.png" ];

PNG is not a desktop item.
Install these files manually
