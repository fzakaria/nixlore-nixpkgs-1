From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.unstructured: 0.16.8 -> 0.16.10
Date: Mon, 09 Dec 2024 22:18:00 +0000
Message-ID: <363317.rc1876840963@nixpkgs.nixlore.dev>
In-Reply-To: <363317.rc1875131740@nixpkgs.nixlore.dev>
References: <363317@nixpkgs.nixlore.dev> <363317.rc1875131740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363317#discussion_r1876840963
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
> @@ -57,39 +113,7 @@
> [...]
> -    huggingflace = [
> -      langdetect
> -      sacremoses
> -      sentencepiece
> -      torch
> -      transformers
> -    ];
> -    local-inference = [ unstructured-inference ];

Yes i saw, i basically have to do the same for that package :-(
