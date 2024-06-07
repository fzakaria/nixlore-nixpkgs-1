From: "TLINDEN" <TLINDEN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Fri, 07 Jun 2024 20:12:00 +0000
Message-ID: <316080.rc1631645391@nixpkgs.nixlore.dev>
In-Reply-To: <316080.rc1631602074@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev> <316080.rc1631602074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1631645391
X-GitHub-Login: TLINDEN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metal-stack-metalctl/package.nix b/pkgs/by-name/me/metal-stack-metalctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "metal-stack-metalctl";
> +
> +  version = "0.16.2";
> +  gitversion = "tags/v0.16.2-0-gf9c3071";  # git describe --long --all
> +  gitsha = "f9c3071b";                     # git rev-parse --short=8 HEAD
> +  gittime = "2024-05-17T19:05:41+02:00";   # date --iso-8601=seconds

How can I get 1 patch for all the suggested changes so that I can test it?

And besides - why do you suggest this, what is wrong with the nix file? It builds and all tests ran ok.

Thanks, Tom
