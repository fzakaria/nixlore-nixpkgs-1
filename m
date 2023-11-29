From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.mes: 0.24.2 -> 0.25
Date: Wed, 29 Nov 2023 06:23:08 +0000
Message-ID: <268839.rc1408801558@nixpkgs.nixlore.dev>
In-Reply-To: <268839.rc1401998595@nixpkgs.nixlore.dev>
References: <268839@nixpkgs.nixlore.dev> <268839.rc1401998595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268839#discussion_r1408801558
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -163,7 +163,7 @@ lib.makeScope
>  
>      ln-boot = callPackage ./ln-boot { };
>  
> -    mes = lib.recurseIntoAttrs (callPackage ./mes { });

It was added so that ofborg would pick up `.compiler` and `.libs`, which is suppose is unnecessary as they will be built as dependencies elsewhere.
