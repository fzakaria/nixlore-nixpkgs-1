From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add option typesHashMaxSize
Date: Thu, 12 Sep 2024 18:51:09 +0000
Message-ID: <341072.rc1757403445@nixpkgs.nixlore.dev>
In-Reply-To: <341072.rc1757382924@nixpkgs.nixlore.dev>
References: <341072@nixpkgs.nixlore.dev> <341072.rc1757382924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341072#discussion_r1757403445
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -896,6 +893,22 @@ in
> [...]
> +          Sets the maximum size of the types hash tables.
> +
> +          When recommendedOptimisation is disabled nginx fails to start because the
> +          mailmap mime.types database contains 1026 entries and the default is only
> +          1024. Setting to a higher number to remove the need to overwrite it because
> +          nginx does not allow duplicated settings.
> +
> +          It is recommended that the minimum size be used.

Thanks, fixed.
