From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gopher: 3.0.17 -> 3.0.19
Date: Thu, 05 Jun 2025 23:43:12 +0000
Message-ID: <414251.rc2130954174@nixpkgs.nixlore.dev>
In-Reply-To: <414251.patch.822692508a9a@nixpkgs.nixlore.dev>
References: <414251@nixpkgs.nixlore.dev> <414251.patch.822692508a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414251#discussion_r2130954174
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher/package.nix b/pkgs/by-name/go/gopher/package.nix
> @@ -7,21 +7,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gopher";
> -  version = "3.0.17";

Commit message should read: 3.0.*17* -> 3.0.19.
