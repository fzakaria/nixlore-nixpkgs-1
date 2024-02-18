From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Sun, 18 Feb 2024 12:16:11 +0000
Message-ID: <289546.rc1493752689@nixpkgs.nixlore.dev>
In-Reply-To: <289546.patch.f42b16bb43db@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev> <289546.patch.f42b16bb43db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#discussion_r1493752689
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

I don't think the above lines are necessary, would be onboard with removing them @D3vil0p3r?
