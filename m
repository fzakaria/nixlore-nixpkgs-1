From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:49:59 +0000
Message-ID: <386013.rc1976424161@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976424161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -434,6 +434,7 @@ in {
>    gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix {};
>    glance = runTest ./glance.nix;
>    glances = runTest ./glances.nix;
> +  glitchtip = handleTest ./glitchtip.nix {};

New tests should be using runTests
