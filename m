From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjpegtools: fix clang-19 by removing dead code
Date: Wed, 13 Nov 2024 12:06:06 +0000
Message-ID: <355618.r2432905089@nixpkgs.nixlore.dev>
In-Reply-To: <355618@nixpkgs.nixlore.dev>
References: <355618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355618#pullrequestreview-2432905089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks identical to @trofi’s [upstreamed fix](https://sourceforge.net/p/mjpeg/Code/3513/) for GCC 15, but I don’t think we can easily fetch patches from SourceForge SVN commits, so LGTM.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
