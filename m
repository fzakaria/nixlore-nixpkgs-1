From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 20 Mar 2024 23:12:42 +0000
Message-ID: <297434.rc1533027770@nixpkgs.nixlore.dev>
In-Reply-To: <297434.rc1532464929@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.rc1532464929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1533027770
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,39 @@
> +{ system ? builtins.currentSystem,

But that's the point of `passthru.tests` basically.

NixOS in this context works like a framework.
