From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add passthru.binlore for passwd
Date: Wed, 23 Sep 2026 00:08:00 +0000
Message-ID: <342536.rc4077803070@nixpkgs.nixlore.dev>
In-Reply-To: <342536.patch.fecf51f5c75f@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev> <342536.patch.fecf51f5c75f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536#discussion_r4077803070
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -20,6 +20,8 @@
>    withTcb ? lib.meta.availableOn stdenv.hostPlatform tcb,
>    tcb,
>    cmocka,
> +  binlore,
> +  shadow,

```suggestion
```
