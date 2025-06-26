From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 6.10.0
Date: Thu, 26 Jun 2025 00:39:22 +0000
Message-ID: <420022.rc2167860488@nixpkgs.nixlore.dev>
In-Reply-To: <420022.rc2167750048@nixpkgs.nixlore.dev>
References: <420022@nixpkgs.nixlore.dev> <420022.rc2167750048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420022#discussion_r2167860488
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -25,26 +26,41 @@
> [...]
>  
>    patches = [
>      # upstream has a custom way of specifying a cargo vendor-directory
>      # we'll remove that logic, since cargoSetupHook from nixpkgs works better
>      ./dont-use-custom-vendoring-logic.patch
> +
> +    ./add-missing-headers.patch
> +    ./reorder-dependencies.patch

I have done so.
