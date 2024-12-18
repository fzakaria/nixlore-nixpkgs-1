From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image: 2.8.2 -> 2.8.3
Date: Wed, 18 Dec 2024 22:00:21 +0000
Message-ID: <366222.c2552344552@nixpkgs.nixlore.dev>
In-Reply-To: <366222@nixpkgs.nixlore.dev>
References: <366222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366222#issuecomment-2552344552
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving to draft as it breaks `SDL2_image_2_0` with `SDL2_image` which for some reason shares the expression:
> 
> ```
>       > autoreconf: error: automake failed with exit status: 1
>        For full logs, run 'nix log /nix/store/dcfzmq79hz9wi6ppi2kcnrp0r4iiyzrr-SDL2_image-2.0.5.drv'.
> ```

Tweaked the patch phase to provide enough files to allow `autoreconf`. Ready for review.
