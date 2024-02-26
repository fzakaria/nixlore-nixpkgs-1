From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Mon, 26 Feb 2024 12:05:24 +0000
Message-ID: <281360.rc1502508998@nixpkgs.nixlore.dev>
In-Reply-To: <281360.patch.78c63804e94f@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev> <281360.patch.78c63804e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#discussion_r1502508998
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.4.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/keiko233/clash-nyanpasu/releases/download/v${version}/clash-nyanpasu_${version}_amd64.deb";
> +    hash = "sha256-cxaq7Rndf0ytEaqc7CGQix5SOAdsTOoTj1Jlhjr5wEA=";
> +  };
> +
> +  # use builtin clash binaries, as clash-meta in nixpkgs is outdated

Does the comment still apply on master?
