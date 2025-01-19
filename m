From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Sun, 19 Jan 2025 15:54:31 +0000
Message-ID: <366190.rc1921583689@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1921583689
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -68,36 +69,38 @@ in
>    };
>  
>    imports = [
> -    (lib.mkRemovedOptionModule [ "services" "bird" ] "Use services.bird2 instead")
> -    (lib.mkRemovedOptionModule [ "services" "bird6" ] "Use services.bird2 instead")
> +    (lib.mkRemovedOptionModule [ "services" "bird2" ]

because its not renamed but actually changed in this case. and having a general services.bird makes more sense in the first place as thats the general practice on nixpkgs in general, this is just bikeshedding imo and preventing useful things from happening on nixpkgs.
