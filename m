From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `buildGoPackage`: remove
Date: Tue, 19 Nov 2024 15:16:58 +0000
Message-ID: <349478.rc1848554717@nixpkgs.nixlore.dev>
In-Reply-To: <349478.rc1846535598@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev> <349478.rc1846535598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478#discussion_r1848554717
X-GitHub-Login: GetPsyched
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

Yeah, that's hard to see because the identifier moved to a different line. This should be solved when the helper command is made.

EDIT: #357383
