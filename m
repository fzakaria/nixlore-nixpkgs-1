From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: fix build
Date: Sat, 19 Apr 2025 12:56:45 +0000
Message-ID: <400016.rc2051471081@nixpkgs.nixlore.dev>
In-Reply-To: <400016.patch.449731d58e6a@nixpkgs.nixlore.dev>
References: <400016@nixpkgs.nixlore.dev> <400016.patch.449731d58e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400016#discussion_r2051471081
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch b/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
> @@ -37,8 +37,8 @@ index a1b30f29e..cb22f8724 100755
>           sys.exit(f"Error: {str(e)}. Try 'sudo python3 -m pip install <module-name>'")
>  -    if not ((0, 22, 0) <= aiorpcx._version < (0, 23)):
>  -        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.23')
> -+    if not ((0, 22, 0) <= aiorpcx._version < (0, 24)):
> -+        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.24')
> ++    if not ((0, 22, 0) <= aiorpcx._version < (0, 25)):
> ++        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.25')

I don't want to see someone bumping it again at some point. Just remove it
