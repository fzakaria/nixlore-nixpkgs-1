From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 19:49:12 +0000
Message-ID: <309327.rc2070719770@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc2067703933@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc2067703933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070719770
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/unwrapped.nix b/pkgs/by-name/ol/olympus/unwrapped.nix
> @@ -0,0 +1,106 @@
> [...]
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Cross-platform GUI Everest installer and Celeste mod manager";
> +    homepage = "https://github.com/EverestAPI/Olympus";
> +    downloadPage = "https://everestapi.github.io/#olympus";

added as in unwrapped and wrapped version inherits.
