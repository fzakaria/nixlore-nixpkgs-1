From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Thu, 28 Mar 2024 12:46:39 +0000
Message-ID: <298149.rc1542905923@nixpkgs.nixlore.dev>
In-Reply-To: <298149.rc1536848464@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.rc1536848464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1542905923
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, jre

What are you thought on this ? @jlesquembre
