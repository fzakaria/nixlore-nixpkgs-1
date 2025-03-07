From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 11:47:06 +0000
Message-ID: <370444.rc1984928008@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1984928008
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1132,6 +1132,7 @@ in {
>    user-home-mode = handleTest ./user-home-mode.nix {};
>    ustreamer = handleTest ./ustreamer.nix {};
>    uwsgi = handleTest ./uwsgi.nix {};
> +  vars = handleTest ./vars.nix {};

This placed seemed pretty ordered until this line got added. Or is `all-tests.nix` also just kindasorted like `module-list.nix` :)
