From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: fix GC service
Date: Tue, 12 Dec 2023 12:50:38 +0000
Message-ID: <273698.rc1423946490@nixpkgs.nixlore.dev>
In-Reply-To: <273698@nixpkgs.nixlore.dev>
References: <273698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273698#discussion_r1423946490
X-GitHub-Login: jian-lin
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

FYI, this has already been fixed in https://github.com/NixOS/nixpkgs/pull/273491
