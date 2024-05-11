From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sat, 11 May 2024 14:03:38 +0000
Message-ID: <310847.rc1597453804@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597453804
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,41 @@
> [...]
>    src = fetchFromGitHub {
> +    inherit rev;
>      owner = "Wikinaut";
>      repo = "agrep";
> -    # This repository has numbered versions, but not Git tags.
> -    rev = "eef20411d605d9d17ead07a0ade75046f2728e21";
> -    sha256 = "14addnwspdf2mxpqyrw8b84bb2257y43g5ccy4ipgrr91fmxq2sk";
> +    sha256 = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";

```suggestion
    hash = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";
```
