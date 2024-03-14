From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdirstat: add myself as maintainer
Date: Thu, 14 Mar 2024 02:43:40 +0000
Message-ID: <295577.rc1524133328@nixpkgs.nixlore.dev>
In-Reply-To: <295577.rc1523271007@nixpkgs.nixlore.dev>
References: <295577@nixpkgs.nixlore.dev> <295577.rc1523271007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295577#discussion_r1524133328
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdirstat/package.nix b/pkgs/by-name/qd/qdirstat/package.nix
> @@ -51,7 +54,7 @@ mkDerivation {
>      description = "Graphical disk usage analyzer";
>      homepage = src.meta.homepage;

Should I make a treewide PR to replace `src.meta.homepage` and `inherit (src.meta) homepage` with URLs?
