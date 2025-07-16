From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib60870: update mbedtls
Date: Wed, 16 Jul 2025 13:29:16 +0000
Message-ID: <425512.c3078630378@nixpkgs.nixlore.dev>
In-Reply-To: <425512@nixpkgs.nixlore.dev>
References: <425512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425512#issuecomment-3078630378
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems our library file is prefixed superfluously with `lib`:
> 
> ```shell
> at 10:14:13 zsh ❯ ll /nix/store/12lwxgpsyhr6vp0snc2709vlmf38gnjh-lib60870-2.3.6/lib
> total 844
> -r--r--r-- 1 root root 464024 Jan  1  1970 liblib60870.a
> lrwxrwxrwx 1 root root     20 Jan  1  1970 liblib60870.so -> liblib60870.so.2.3.5
> -r-xr-xr-x 1 root root 394768 Jan  1  1970 liblib60870.so.2.3.5
> ```

This was already reported in https://github.com/mz-automation/lib60870/issues/126, but there wasn't any response from upstream.
