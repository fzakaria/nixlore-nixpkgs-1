From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:18:07 +0000
Message-ID: <333923.rc1759769515@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759769515
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-gWtwIqi6fCrDDi4M+XPoJva8yFBTOWAyEsXt6OlNeDQ=";
>    };
>  
> +  strictDeps = true;

Doesn't this break the GTK app hook?
