From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.1 -> 1.11.2, julia_19{,-bin}: drop
Date: Thu, 05 Dec 2024 01:05:26 +0000
Message-ID: <361178.rc1870477000@nixpkgs.nixlore.dev>
In-Reply-To: <361178.r2480217169@nixpkgs.nixlore.dev>
References: <361178@nixpkgs.nixlore.dev> <361178.r2480217169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361178#discussion_r1870477000
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -572,6 +572,8 @@ mapAliases {
>  
>    # Julia
>    julia_16-bin = throw "'julia_16-bin' has been removed from nixpkgs as it has reached end of life"; # Added 2024-10-08
> +  julia_19-bin = throw "'julia_19-bin' has been removed from nixpkgs as it has reached end of life"; # Added 2024-12-02

AFAICT Julia 1.9 is still maintained, do we actually need to remove it at this point?

It sounds like 1.6 has become unmaintained, but releases after that are still maintained:

https://discourse.julialang.org/t/julia-v1-11-0-has-been-released-and-v1-10-is-now-lts/121064
