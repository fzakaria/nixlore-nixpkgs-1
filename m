From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 9.6.16 -> 10.0.5
Date: Sat, 25 May 2024 18:00:06 +0000
Message-ID: <314508.rc1614791925@nixpkgs.nixlore.dev>
In-Reply-To: <314508.patch.6f8ce597d0d5@nixpkgs.nixlore.dev>
References: <314508@nixpkgs.nixlore.dev> <314508.patch.6f8ce597d0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314508#discussion_r1614791925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
> @@ -20,6 +20,7 @@ buildGoModule rec {
>        local-relay = callPackage ./test-local-relay.nix { };

Can you fix the test, please?
