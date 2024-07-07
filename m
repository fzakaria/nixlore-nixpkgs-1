From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sun, 07 Jul 2024 15:43:03 +0000
Message-ID: <325175.c2212489475@nixpkgs.nixlore.dev>
In-Reply-To: <325175@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#issuecomment-2212489475
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: attribute 'hostPlatform' missing

       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/darwin/override-sdk.nix:412:29:

          411|       # deployment target does not require replacing the libc or SDK dependencies.
          412|       // lib.optionalAttrs (old.hostPlatform.darwinSdkVersion != darwinSdkVersion) {
             |                             ^
          413|         allowedRequisites = null;
```
Weird CI error.
