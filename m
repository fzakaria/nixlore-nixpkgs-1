From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 24 Jun 2024 16:49:29 +0000
Message-ID: <307068.rc1651338979@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1648366662@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1648366662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1651338979
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch b/pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
> @@ -1,4 +1,4 @@
> -From 7a27556920fe1feefd17096841c8f3ca1294a1b3 Mon Sep 17 00:00:00 2001
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

I think the instructions were not followed at some point.

We have

```
`git -c format.signoff=false format-patch v${version} --no-numbered --zero-commit --no-signature`.
```

which zeros out the commit numbers.   I guess the instructions were not followed in 255
