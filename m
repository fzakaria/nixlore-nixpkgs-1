From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Mon, 30 Jun 2025 09:48:29 +0000
Message-ID: <412906.rc2174675192@nixpkgs.nixlore.dev>
In-Reply-To: <412906.rc2174576939@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev> <412906.rc2174576939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#discussion_r2174675192
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -2,44 +2,70 @@
> [...]
> +  # TODO build duplicati from source https://github.com/duplicati/duplicati/blob/master/.github/workflows/build-packages.yml
>    pname = "duplicati";
> -  version = "2.1.0.2";
> -  channel = "beta";
> -  build_date = "2024-11-29";
> +  version = "2.1.0.5";
> +  channel = "stable";
> +  buildDate = "2025-03-04";

I prefer the current version, passthru isn't really meant for overrides
