From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Tue, 26 Mar 2024 14:58:52 +0000
Message-ID: <293817.rc1539428908@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1538126470@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1538126470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1539428908
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    passthru = {
> +      inherit client;
> +    };
> +    meta = with lib; {
> +      homepage = "https://github.com/Yooooomi/your_spotify";
> +      changelog = "https://github.com/Yooooomi/your_spotify/releases/tag/${version}";
> +      description = "Self-hosted application that tracks what you listen and offers you a dashboard to explore statistics about it";
> +      license = licenses.gpl3;

Changed it.
