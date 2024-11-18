From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Mon, 18 Nov 2024 08:45:51 +0000
Message-ID: <349478.rc1846099655@nixpkgs.nixlore.dev>
In-Reply-To: <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1846099655
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2718,28 +2718,19 @@
> [...]
> -  "example-for-buildgopackage": [
> -    "index.html#example-for-buildgopackage"
> -  ],
> -  "ssec-go-common-attributes": [
> -    "index.html#ssec-go-common-attributes"
> +    "index.html#buildGoPackage-migration",
> +    "index.html#ssec-go-legacy",
> +    "example-for-buildgopackage"

```suggestion
    "index.html#example-for-buildgopackage"
```
Sorry, my mistake in the previous review!
