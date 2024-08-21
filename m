From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.16-unstable-2024-08-18
Date: Wed, 21 Aug 2024 09:01:15 +0000
Message-ID: <336255.c2301535453@nixpkgs.nixlore.dev>
In-Reply-To: <336255@nixpkgs.nixlore.dev>
References: <336255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336255#issuecomment-2301535453
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg fails with `error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "glew-egl" at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/zu/zutty/package.nix:10'`

I don't know what the problem is. Initially, I thought that this is because `glew-egl` is not supported on all platforms but zutty's package definition is for [linux only](https://github.com/NixOS/nixpkgs/pull/336255/files#diff-f74a8bad5debfaeb697a41681939b9ebe6704d885dbe7297a3449b4551d13b12R56) anyways.
