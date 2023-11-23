From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Thu, 23 Nov 2023 18:28:31 +0000
Message-ID: <266362.rc1403657272@nixpkgs.nixlore.dev>
In-Reply-To: <266362.patch.6816f28c960c@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev> <266362.patch.6816f28c960c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#discussion_r1403657272
X-GitHub-Login: roberth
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

Does `.gitignore` have a `.gitignore` extension, or no extension at all? In ~other words, does the empty basename exist?
