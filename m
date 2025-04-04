From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: init cosmic modules
Date: Fri, 04 Apr 2025 21:47:16 +0000
Message-ID: <396131.rc2029472297@nixpkgs.nixlore.dev>
In-Reply-To: <396131.patch.c90ef8225737@nixpkgs.nixlore.dev>
References: <396131@nixpkgs.nixlore.dev> <396131.patch.c90ef8225737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396131#discussion_r2029472297
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -338,6 +338,8 @@ in
>    containers-unified-hierarchy = handleTest ./containers-unified-hierarchy.nix { };
>    convos = handleTest ./convos.nix { };
>    corerad = handleTest ./corerad.nix { };
> +  cosmic = handleTest ./cosmic/cosmic.nix { };

Should start as runTest.
