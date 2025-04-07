From: "A-jay98" <A-jay98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-04
Date: Mon, 07 Apr 2025 21:25:40 +0000
Message-ID: <396080.c2784663788@nixpkgs.nixlore.dev>
In-Reply-To: <396080@nixpkgs.nixlore.dev>
References: <396080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396080#issuecomment-2784663788
X-GitHub-Login: A-jay98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I'm getting the following error after this PR:
I'm on MacOS arm btw. 
```
error: hash mismatch in fixed-output derivation '/nix/store/xgz9d28qwwy2rn7bhzsrxlzcvjbhj9gl-source.drv':
         specified: sha256-eDJRTLYKHcL7yAgFL8vZQh9zp5fBxcZRsWChp8y3Am0=
            got:    sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=
error: 1 dependencies of derivation '/nix/store/yp6wfcx0hv29hkxlp9nxxvpc5naj3k5v-ocamllex-grammar-0.0.0+rev=c5cf996.drv' failed to build
```
