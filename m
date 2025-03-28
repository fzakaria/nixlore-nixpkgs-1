From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: make teleport_17 default version
Date: Fri, 28 Mar 2025 12:28:56 +0000
Message-ID: <393709.rc2018572211@nixpkgs.nixlore.dev>
In-Reply-To: <393709.patch.298233253d6f@nixpkgs.nixlore.dev>
References: <393709@nixpkgs.nixlore.dev> <393709.patch.298233253d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393709#discussion_r2018572211
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -23,7 +23,7 @@ let
>          buildGoModule = buildGo123Module;
>        }
>      );
> -    teleport = teleport_16;
> +    teleport = teleport_17;

nit, should have caught earlier: let's order the `teleport` key either before or after all the `teleport_XX` keys?
