From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add workaround for https://github.com/NixOS/nix/issues/9487
Date: Sun, 03 Mar 2024 15:48:40 +0000
Message-ID: <278064.rc1510307646@nixpkgs.nixlore.dev>
In-Reply-To: <278064.patch.5b274d5f017b@nixpkgs.nixlore.dev>
References: <278064@nixpkgs.nixlore.dev> <278064.patch.5b274d5f017b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278064#discussion_r1510307646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -596,6 +596,7 @@ in {
>    nginx-variants = handleTest ./nginx-variants.nix {};
>    nifi = handleTestOn ["x86_64-linux"] ./web-apps/nifi.nix {};
>    nitter = handleTest ./nitter.nix {};
> +  nix-config = handleTest ./nix-serve.nix {};

```suggestion
  nix-config = handleTest ./nix-config.nix {};
```
