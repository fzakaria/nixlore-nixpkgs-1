From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Sun, 24 Mar 2024 12:56:54 +0000
Message-ID: <298535.rc1536810467@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1536792226@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1536792226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1536810467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix b/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix
> @@ -0,0 +1,47 @@
> +{ lib

> having it in a different name than what is commonly used

Hum... Data venia, what is the evidence this is a commonly used name?

Because, if you are talking about other distros, Repology says only we at Nixpkgs do this:

https://repology.org/projects/?search=graphicsmagick
https://repology.org/projects/?search=imagemagick

The blue background is a mark of an exclusive package, no other package manager uses it.

Nonetheless I will revert this.
