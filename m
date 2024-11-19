From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 03:31:11 +0000
Message-ID: <356353.rc1847589844@nixpkgs.nixlore.dev>
In-Reply-To: <356353.rc1847566966@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev> <356353.rc1847566966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#discussion_r1847589844
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
> @@ -11,29 +11,22 @@
> [...]
> -      "curve25519-dalek-4.1.3" = "sha256-bPh7eEgcZnq9C3wmSnnYv0C4aAP+7pnwk9Io29GrI4A=";
> -      "presage-0.6.2" = "sha256-t9t8ecPtefI/jYlk+Ul8WdgH26VJIkfMptbKxprekS0=";
> -      "qr2term-0.3.1" = "sha256-U8YLouVZTtDwsvzZiO6YB4Pe75RXGkZXOxHCQcCOyT8=";
> -    };
> -  };
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-YeRrd2ybCTVAu7EyAZg82eqUP9wvsA8GArdn0oY1eMg=";

Thanks for sharing. :pray:  I have added rebased commit as https://github.com/NixOS/nixpkgs/commit/9e335902fb3efcfbd279680aabcfdaa2005da342, it does not make error now.

```console
> nix build .#gurk-rs
> ./result/bin/gurk --version
gurk 0.5.2-dev
```
