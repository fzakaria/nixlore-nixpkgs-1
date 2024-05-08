From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 17:58:52 +0000
Message-ID: <305026.rc1594431551@nixpkgs.nixlore.dev>
In-Reply-To: <305026.patch.cfef34658abb@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev> <305026.patch.cfef34658abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#discussion_r1594431551
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -47,10 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      x86_64-linux = "sha256-K2yJdoi+bJpz0Xf2MHlFzQXbP+H3uVE2hYfkzoB7vBE=";
> -      aarch64-linux = "sha256-ZiA6XKPnkoAl9m2vEJth2wyDxj61Efye4cUk+76znnM=";
> -      x86_64-darwin = "sha256-wh5Y47c5qD2PctROP9AWqLDs7H5S2/8X0zxkSMkr1xQ=";
> -      aarch64-darwin = "sha256-e2h4bLVnSEtZcHERsfkNmawgxQHQXxgXrNlFKB+IRTw=";
> +      x86_64-linux = "sha256-eY4n8XN+ItCqECUe/L96qQ412fiwekGqTuLW4GphBnw=";
> +      aarch64-linux = "sha256-MZzuqGhmxbDOCMzBP9jHOPrHk6ENusvyX7iDyaq+lD4=";
> +      x86_64-darwin = lib.fakeHash;
> +      aarch64-darwin = lib.fakeHash;

```suggestion
      x86_64-darwin = "sha256-3O/YDZNQ7mTvDF6hRKPekQifOjUBLc4pYYn1WJdtPP4=";
      aarch64-darwin = "sha256-NwTIUxTmB637Ibr6Zuwu3ah3fFtZqfc9usf0I+CAORU=";
```
