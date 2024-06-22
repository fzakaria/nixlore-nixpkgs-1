From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Sat, 22 Jun 2024 09:58:30 +0000
Message-ID: <318712.rc1649622123@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1644982870@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1644982870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1649622123
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> +{ lib }:
> +{
> +  ipv6 = {

Personally, I think the "ip" prefix gives more clarity.
`network.v6.func` looks weird.
