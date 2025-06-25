From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netgen: 6.2.2501 -> 6.2.2504
Date: Wed, 25 Jun 2025 17:59:40 +0000
Message-ID: <417423.rc2167303423@nixpkgs.nixlore.dev>
In-Reply-To: <417423.rc2167066910@nixpkgs.nixlore.dev>
References: <417423@nixpkgs.nixlore.dev> <417423.rc2167066910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417423#discussion_r2167303423
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -163,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
>        mkdir -p $out/Applications/netgen.app/Contents/{MacOS,Resouces}

I don't have a mac either, so unfortunately I also can't test. I just noticed this as I was backporting.
