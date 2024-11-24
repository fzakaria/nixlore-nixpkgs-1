From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Sun, 24 Nov 2024 01:59:11 +0000
Message-ID: <297096.c2495750172@nixpkgs.nixlore.dev>
In-Reply-To: <297096@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#issuecomment-2495750172
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing with:

```
       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "addOpenGLRunpath" at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/by-name/gd/gdlauncher-carbon/package.nix:16'
```
