From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfixadmin: refactor, replace use of deprecated postgresql port option with new one, `set -o pipefail`
Date: Sat, 01 Mar 2025 11:58:23 +0000
Message-ID: <362463.rc1976394421@nixpkgs.nixlore.dev>
In-Reply-To: <362463@nixpkgs.nixlore.dev>
References: <362463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362463#discussion_r1976394421
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -221,3 +221,5 @@ adb9714bd909df283c66bbd641bd631ff50a4260
>  667d42c00d566e091e6b9a19b365099315d0e611
>  84d4f874c2bac9f3118cb6907d7113b3318dcb5e
>  
> +# nixos/postfixadmin: format with nixfmt-rfc-style
> +f3b435c2cf25264dcc2a117c20086154cb6477ef

This is already out-of-date, after a rebase. If you want to add any commits to git-blame-ignore, I suggest you do that in a follow up PR, after this one has been merged and the hashes are stable.
