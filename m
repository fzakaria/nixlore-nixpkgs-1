From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-combined: fix eval
Date: Tue, 04 Jun 2024 12:07:34 +0000
Message-ID: <317172.rc1625881741@nixpkgs.nixlore.dev>
In-Reply-To: <317172.rc1625877343@nixpkgs.nixlore.dev>
References: <317172@nixpkgs.nixlore.dev> <317172.rc1625877343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317172#discussion_r1625881741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -125,6 +125,7 @@ in rec {
>          "nixos.tests.ipv6"
>          "nixos.tests.login"
>          "nixos.tests.misc.default"

Ah. got it.
