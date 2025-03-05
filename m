From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 05 Mar 2025 13:10:48 +0000
Message-ID: <387274.rc1981368460@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r1981368460
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -644,6 +644,7 @@ in {
>    matter-server = handleTest ./matter-server.nix {};
>    matomo = runTest ./matomo.nix;
>    matrix-appservice-irc = runTest ./matrix/appservice-irc.nix;
> +  matrix-authentication-service = handleTest ./matrix/matrix-authentication-service.nix {};

```suggestion
  matrix-authentication-service = runTest ./matrix/matrix-authentication-service.nix;
```
