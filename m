From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Thu, 23 Nov 2023 18:26:13 +0000
Message-ID: <266362.rc1403656170@nixpkgs.nixlore.dev>
In-Reply-To: <266362.patch.6816f28c960c@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev> <266362.patch.6816f28c960c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#discussion_r1403656170
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -894,6 +894,37 @@ expectEqual \
> [...]
> +tree=(
> +    [a]=0
> +    [a.]=1
> +    [a.b]=0
> +    [a.b.]=1
> +    [a.b.c]=0
> +)
> +checkFileset 'fileFilter (file: file.hasExt "") ./.'

```suggestion
checkFileset 'fileFilter (file: file.hasExt "") ./.'

```
