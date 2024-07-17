From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: init at 2.0.7
Date: Wed, 17 Jul 2024 15:00:26 +0000
Message-ID: <311927.rc1681215851@nixpkgs.nixlore.dev>
In-Reply-To: <311927.patch.0abdf4735860@nixpkgs.nixlore.dev>
References: <311927@nixpkgs.nixlore.dev> <311927.patch.0abdf4735860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311927#discussion_r1681215851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      providerNames
> +    ;
> +    tests = nixosTests.music-assistant;
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/music-assistant/server/releases/tag/${version}";
> +    description = "Music Assistant is a music library manager for your offline and online music sources which can easily stream your favourite music to a wide range of supported players";

```suggestion
    description = "Music Assistant is a music library manager for your music which can stream it to a wide range of supported players";
```
I tried to shorten that a bit
