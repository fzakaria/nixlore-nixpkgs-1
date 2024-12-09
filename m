From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.unstructured: 0.16.8 -> 0.16.10
Date: Mon, 09 Dec 2024 00:59:46 +0000
Message-ID: <363317.rc1875131740@nixpkgs.nixlore.dev>
In-Reply-To: <363317@nixpkgs.nixlore.dev>
References: <363317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363317#discussion_r1875131740
X-GitHub-Login: getchoo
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

This breaks eval for `unstructured-api`
