From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 20 Mar 2024 16:55:02 +0000
Message-ID: <297434.rc1532464929@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1532464929
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,39 @@
> +{ system ? builtins.currentSystem,

Please add this test to `ly`'s `passthru.tests` so a bump from r-ryantm also runs this test.
