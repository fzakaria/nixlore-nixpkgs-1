From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.00 -> 6.36.02
Date: Fri, 11 Jul 2025 16:46:35 +0000
Message-ID: <424032.rc2201271188@nixpkgs.nixlore.dev>
In-Reply-To: <424032.rc2201114125@nixpkgs.nixlore.dev>
References: <424032@nixpkgs.nixlore.dev> <424032.rc2201114125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424032#discussion_r2201271188
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/setup-hook.sh b/pkgs/by-name/ro/root/setup-hook.sh
> @@ -1,9 +1,3 @@
> -thisroot () {
> -    source @out@/bin/thisroot.sh
> -}
> -
> -postHooks+=(thisroot)
> -

Sounds like that breaks existing uses of root with python?
