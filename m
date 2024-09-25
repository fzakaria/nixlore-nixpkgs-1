From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 12:09:39 +0000
Message-ID: <342487.rc1775109306@nixpkgs.nixlore.dev>
In-Reply-To: <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1775109306
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-rO9tSgtO9q1ad0lzD8aINZhDupR5Q27ZPZPX/S7BM+I=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin (
> +    with darwin.apple_sdk.frameworks;
> +    [
> +      Appkit

```suggestion
      AppKit
```
Build fails bc of this. `Appkit` isn't recognized. Trying to build right now using `AppKit`.
