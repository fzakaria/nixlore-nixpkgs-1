From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Thu, 13 Feb 2025 13:05:05 +0000
Message-ID: <381342.c2656541226@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2656541226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: Which versions do we need to support ?

3 of them are currently being tested:

https://github.com/NixOS/nixpkgs/blob/78fdbc78fd839bc912bdd2e47c79b336fe97cca1/lib/tests/release.nix#L8

I think this is really neat overall, but testing with multiple Nix versions is fairly important. However I think it would be fine to drop `nixVersions.minimum` (2.3), because that version is mainly just needed to allow evaluating Nixpkgs to upgrade Nix itself.
