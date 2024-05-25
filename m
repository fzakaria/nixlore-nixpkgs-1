From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Sat, 25 May 2024 12:01:45 +0000
Message-ID: <311836.rc1614615592@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1614615592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/source.nix b/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
> @@ -0,0 +1,8 @@
> +{ lib, fetchcvs }:

Presumably forgot to remove this `lib` after using `lib.fakeSha256`? :)
