From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Mon, 12 Aug 2024 19:32:24 +0000
Message-ID: <333700.rc1714275534@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1713945286@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1713945286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1714275534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 whatsie -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +

Hum... maybe it requires X11 (or Wayland or anything similar). Let's forget this for now.
