From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Mon, 18 Nov 2024 11:52:02 +0000
Message-ID: <353392.rc1846456436@nixpkgs.nixlore.dev>
In-Reply-To: <353392.rc1846230432@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.rc1846230432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1846456436
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/greatscottgadgets/cynthion/releases/tag/${version}";
> +    description = "Python package and utilities for the Great Scott Gadgets Cynthion USB Test Instrument";
> +    homepage = "https://github.com/greatscottgadgets/cynthion";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ carlossless ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Actually no. Thanks for spotting this!

I think I added this because I thought those two were the officially supported platforms, but that's actually not the case. Supported platforms are not mentioned.

I removed it now.
