From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: add meta.mainProgram
Date: Wed, 24 Apr 2024 10:20:45 +0000
Message-ID: <306491.rc1577653554@nixpkgs.nixlore.dev>
In-Reply-To: <306491.patch.1d78ac60fe11@nixpkgs.nixlore.dev>
References: <306491@nixpkgs.nixlore.dev> <306491.patch.1d78ac60fe11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306491#discussion_r1577653554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
> @@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = licenses.mit;
>      maintainers = with maintainers; [ afldcr Br1ght0ne moni ckie ];
> +    mainProgram = "polybar";

Maybe letting `nix run nixpkgs#polybar` run `polybar-msg` would be more useful? I don't personally use polybar so needing more opinions
