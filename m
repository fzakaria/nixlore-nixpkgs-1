From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-quattro: init at unstable-2023-06-16
Date: Mon, 20 Nov 2023 09:49:49 +0000
Message-ID: <268647.rc1398927088@nixpkgs.nixlore.dev>
In-Reply-To: <268647.r1739370008@nixpkgs.nixlore.dev>
References: <268647@nixpkgs.nixlore.dev> <268647.r1739370008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268647#discussion_r1398927088
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ia-writer-quattro/default.nix b/pkgs/data/fonts/ia-writer-quattro/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  lib,

`lib` goes fist
