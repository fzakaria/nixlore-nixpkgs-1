From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kommit: init at 1.6.0
Date: Thu, 11 Jul 2024 16:39:43 +0000
Message-ID: <326325.rc1674338048@nixpkgs.nixlore.dev>
In-Reply-To: <326325.rc1674337051@nixpkgs.nixlore.dev>
References: <326325@nixpkgs.nixlore.dev> <326325.rc1674337051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326325#discussion_r1674338048
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kommit/default.nix b/pkgs/kde/misc/kommit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pkg-config,
> +  libgit2,
> +}:
> +mkKdeDerivation rec {
> +  pname = "kommit";
> +  version = "1.6.0";
> +
> +  src = fetchurl {

No, it's not part of any of the large releases.
