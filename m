From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:10:05 +0000
Message-ID: <403839.rc2146807570@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134623877@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134623877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807570
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -245,24 +245,22 @@ let
> [...]
> -                    ;
> -                  _class = class;
> -                }
> -                // specialArgs
> -              );
> -        in
> -        mergeModules prefix (reverseList collected);
> +      collected =

Moved.
