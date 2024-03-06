From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Wed, 06 Mar 2024 17:59:15 +0000
Message-ID: <293817.rc1514931626@nixpkgs.nixlore.dev>
In-Reply-To: <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1514931626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    doDist = false;
> +    passthru = {
> +      inherit client;
> +    };
> +    meta = with lib; {
> +      homepage = "https://github.com/Yooooomi/your_spotify";
> +      changelog = "https://github.com/Yooooomi/your_spotify/releases/tag/${version}";
> +      description = "YourSpotify is a self-hosted application that tracks what you listen and offers you a dashboard to explore statistics about it!";

```suggestion
      description = "Self-hosted application that tracks what you listen and offers you a dashboard to explore statistics about it";
```

See contributing guide, we don't add punctuation and remove the application name
