From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add passthru.binlore for passwd
Date: Wed, 02 Dec 2026 17:16:35 +0000
Message-ID: <342536.rc4773330778@nixpkgs.nixlore.dev>
In-Reply-To: <342536.rc4077803070@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev> <342536.rc4077803070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536#discussion_r4773330778
X-GitHub-Login: Jayman2000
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

Done.
