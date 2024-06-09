From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/renovate: init
Date: Sun, 09 Jun 2024 01:44:22 +0000
Message-ID: <318384.rc1632146591@nixpkgs.nixlore.dev>
In-Reply-To: <318384.patch.dd8e2c72ad9a@nixpkgs.nixlore.dev>
References: <318384@nixpkgs.nixlore.dev> <318384.patch.dd8e2c72ad9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318384#discussion_r1632146591
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -800,6 +800,7 @@ in {
>    redis = handleTest ./redis.nix {};
>    redlib = handleTest ./redlib.nix {};
>    redmine = handleTest ./redmine.nix {};
> +  renovate = handleTest ./renovate.nix {};

Split the test in a separate commit
