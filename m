From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Mon, 18 Nov 2024 08:02:38 +0000
Message-ID: <349478.rc1846044490@nixpkgs.nixlore.dev>
In-Reply-To: <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.patch.2ac1f685b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1846044490
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2723,24 +2723,12 @@
> [...]
>    "buildGoModule-goModules-override": [
>      "index.html#buildGoModule-goModules-override"
>    ],
> -  "ssec-go-legacy": [
> -    "index.html#ssec-go-legacy"
> -  ],
>    "buildGoPackage-migration": [
>      "index.html#buildGoPackage-migration"

```suggestion
    "index.html#buildGoPackage-migration",
    "index.html#ssec-go-legacy",
    "example-for-buildgopackage"
```
