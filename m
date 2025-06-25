From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netgen: 6.2.2501 -> 6.2.2504
Date: Wed, 25 Jun 2025 17:52:19 +0000
Message-ID: <417423.rc2167291833@nixpkgs.nixlore.dev>
In-Reply-To: <417423.rc2167066910@nixpkgs.nixlore.dev>
References: <417423@nixpkgs.nixlore.dev> <417423.rc2167066910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417423#discussion_r2167291833
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -163,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
>        mkdir -p $out/Applications/netgen.app/Contents/{MacOS,Resouces}

Thx for fixing me, i dont have a mac desktop to test if the resources icon do show up.
I have opened a new pr to fix this, see https://github.com/NixOS/nixpkgs/pull/419984.
