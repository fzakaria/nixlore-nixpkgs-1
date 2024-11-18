From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Mon, 18 Nov 2024 13:02:04 +0000
Message-ID: <349478.rc1846547389@nixpkgs.nixlore.dev>
In-Reply-To: <349478.rc1846535598@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.rc1846535598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1846547389
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2718,29 +2718,20 @@
> [...]
> -    "index.html#buildgomodule-parameters"
> +    "index.html#buildgomodule-parameters",
> +    "index.html#ssec-go-common-attributes"
>    ],
>    "ex-buildGoModule": [
>      "index.html#ex-buildGoModule"
>    ],
> -  "buildGoModule-vendorHash": [

It does: https://github.com/NixOS/nixpkgs/pull/349478/files#diff-9499ad98fd024845445ff2f32b424d29f632932b4bbe15dfd9d0f447890bbae6R2764
