From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.auto-entities: init at 1.15.1
Date: Tue, 20 May 2025 22:50:47 +0000
Message-ID: <409144.rc2098988817@nixpkgs.nixlore.dev>
In-Reply-To: <409144.patch.c0b34e03b99b@nixpkgs.nixlore.dev>
References: <409144@nixpkgs.nixlore.dev> <409144.patch.c0b34e03b99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409144#discussion_r2098988817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook preInstall
> +
> +    install -D auto-entities.js $out/auto-entities.js
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

add meta.changelog
