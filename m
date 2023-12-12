From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: fix GC service
Date: Tue, 12 Dec 2023 13:38:09 +0000
Message-ID: <273698.rc1424006026@nixpkgs.nixlore.dev>
In-Reply-To: <273698.rc1423946490@nixpkgs.nixlore.dev>
References: <273698@nixpkgs.nixlore.dev> <273698.rc1423946490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273698#discussion_r1424006026
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/guix/publish.nix b/nixos/tests/guix/publish.nix
> @@ -16,7 +16,7 @@ in {
>        # substitute server which requires Avahi.
>        services.avahi = {
>          enable = true;
> -        nssmdns = true;
> +        nssmdns4 = true;

Got it.
