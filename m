From: "TLINDEN" <TLINDEN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Mon, 10 Jun 2024 07:54:04 +0000
Message-ID: <316080.rc1632760408@nixpkgs.nixlore.dev>
In-Reply-To: <316080.rc1631602074@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev> <316080.rc1631602074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1632760408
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

Well, I don't know this as well. At least from what Github shows me, I can only see a couple of independent visual diffs. I can commit each or only a subset, but that's it. It does not provide a single patch which I can apply to my source to test it.

And I don't understand why there are 6 different diffs in the first place, as these obviously are connected to each other. I can't even put them into a patch file and apply this using `patch` because `patch` needs context.

So I have to manually edit the source remove/change the code line by line. Yes, this is just a small file, so I can do it. But with a larger file I'd just recject this. Nobody applies patches manually by editing a file. So, for the future, if you want to suggest connected changes to a PR author, please do it with ONE diff. Thank you.
