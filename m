From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Wed, 19 Nov 2025 13:54:41 +0000
Message-ID: <371458.rc2542112808@nixpkgs.nixlore.dev>
In-Reply-To: <371458.rc2540583570@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.rc2540583570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2542112808
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -124,6 +124,9 @@
>  
>  - [Szurubooru](https://github.com/rr-/szurubooru), an image board engine inspired by services such as Danbooru, dedicated for small and medium communities. Available as [services.szurubooru](#opt-services.szurubooru.enable).
>  
> +- [LubeLogger](https://lubelogger.com/), a vehicle maintenance and fuel mileage tracker.
> +  Available as [services.lubelogger](option.html#opt-services.lubelogger).

Great tips, thanks. This also exposed that I needed to add the module to `nixos/modules/module-list.nix`.
