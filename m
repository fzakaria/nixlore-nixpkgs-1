From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Mon, 18 Nov 2024 12:53:35 +0000
Message-ID: <349478.rc1846535598@nixpkgs.nixlore.dev>
In-Reply-To: <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1846535598
X-GitHub-Login: hsjobeki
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

Shouldnt this redirect to the new urls?
