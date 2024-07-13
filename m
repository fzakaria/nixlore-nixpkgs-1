From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 11:15:57 +0000
Message-ID: <326770.rc1676808673@nixpkgs.nixlore.dev>
In-Reply-To: <326770.rc1676800227@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev> <326770.rc1676800227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#discussion_r1676808673
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-macos/package.nix b/pkgs/by-name/te/telegram-macos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r Telegram.app $out/Applications
> +    runHook postInstall
> +  '';
> +
> +  meta = {

cc @SuperSandro2000, any input on this will be greatly appreciated
