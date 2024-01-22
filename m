From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.18
Date: Mon, 22 Jan 2024 16:10:31 +0000
Message-ID: <281283.rc1462087766@nixpkgs.nixlore.dev>
In-Reply-To: <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
References: <281283@nixpkgs.nixlore.dev> <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281283#discussion_r1462087766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      The original Ricochet uses onion "v2" hashed-RSA addresses,
> +      which are no longer supported by the Tor network.  Ricochet
> +      Refresh upgrades the original Ricochet protocol to use the
> +      current onion "v3" ed25519 addresses.
> +    '';
> +    homepage = "https://www.ricochetrefresh.net/";
> +    downloadPage = "https://github.com/blueprint-freespeech/ricochet-refresh/releases";
> +    license = lib.licenses.bsd3;

```suggestion
    license = lib.licenses.bsd3;
    platforms = lib.platforms.unix;
```
