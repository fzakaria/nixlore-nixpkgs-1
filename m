From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Mon, 19 Feb 2024 07:36:27 +0000
Message-ID: <289546.rc1494117664@nixpkgs.nixlore.dev>
In-Reply-To: <289546.rc1493752689@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev> <289546.rc1493752689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#discussion_r1494117664
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myrescue/0001-darwin-build-fixes.patch b/pkgs/by-name/my/myrescue/0001-darwin-build-fixes.patch
> @@ -0,0 +1,79 @@
> [...]
> +---
> + compat.h              | 9 +++++++++
> + myrescue-bitmap2ppm.c | 1 +
> + myrescue-stat.c       | 1 +
> + myrescue.c            | 5 +++++
> + 4 files changed, 16 insertions(+)
> + create mode 100644 src/compat.h
> +

Thanks for the explanation and added context, @a-n-n-a-l-e-e, much appreciated. Yes, git includes those lines when formatting patches, yet the `patch` utility does not need them in order to patch the sources, although I think `git apply` does.

What I've observed in nixpkgs is that superfluous or (overly) verbose information should be stripped before findings its way into nixpkgs, hence my above comment. I could be wrong or the convenience to generate and maintaining patches for nix packages has more value in this case.

If you have links to resources for nixpkgs' best practices do post them, happy to learn 🙂
