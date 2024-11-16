From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove some unused shell scripts / hooks
Date: Sat, 16 Nov 2024 03:05:12 +0000
Message-ID: <356254.r2440279183@nixpkgs.nixlore.dev>
In-Reply-To: <356254@nixpkgs.nixlore.dev>
References: <356254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356254#pullrequestreview-2440279183
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Darwin hook is unreferenced so not actually doing anything. If we need it for static builds it’s probably best to merge `libcharset.a` into `libiconv.a` instead.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
