From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.restriction-card: init at 1.2.19
Date: Mon, 14 Jul 2025 00:00:52 +0000
Message-ID: <424387.rc2203636576@nixpkgs.nixlore.dev>
In-Reply-To: <424387.rc2203516271@nixpkgs.nixlore.dev>
References: <424387@nixpkgs.nixlore.dev> <424387.rc2203516271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424387#discussion_r2203636576
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir $out
> +    install -m0644 dist/restriction-card.js $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "🔒 Apply restrictions to Lovelace cards";

:shrug:, removed!
