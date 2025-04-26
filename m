From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: 4.6.3 -> 4.9.1
Date: Sat, 26 Apr 2025 09:46:26 +0000
Message-ID: <397387.rc2061246805@nixpkgs.nixlore.dev>
In-Reply-To: <397387.patch.3b12dc86c510@nixpkgs.nixlore.dev>
References: <397387@nixpkgs.nixlore.dev> <397387.patch.3b12dc86c510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397387#discussion_r2061246805
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -5,9 +5,7 @@
>    unzip,
>  }:
>  let
> -  info =
> -    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
> -      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");

why this change?
