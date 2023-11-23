From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Thu, 23 Nov 2023 20:06:07 +0000
Message-ID: <266362.rc1403699096@nixpkgs.nixlore.dev>
In-Reply-To: <266362.rc1403657272@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev> <266362.rc1403657272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#discussion_r1403699096
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -894,6 +894,37 @@ expectEqual \
> [...]
> +checkFileset 'fileFilter (file:
> +  all file.hasExt [
> +    "b.c.d"
> +    "c.d"
> +    "d"
> +  ]
> +) ./.'
> +

I think it's fine to leave it as is, I added some docs for that: [(diff)](https://github.com/NixOS/nixpkgs/compare/5aaac6d99bc48db19916e5e8f2760694a55169cf..6816f28c960c523e6a30f2ad4a1cc812251f5ffb)
