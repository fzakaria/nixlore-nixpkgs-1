From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: use numpy 1.x
Date: Sat, 23 Nov 2024 17:15:43 +0000
Message-ID: <358375.r2456443384@nixpkgs.nixlore.dev>
In-Reply-To: <358375@nixpkgs.nixlore.dev>
References: <358375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358375#pullrequestreview-2456443384
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No change to drvPath, so this is currently a no-op (but as indicated numpy will update soon). Upstream indeed uses Numpy 1.x, ([src](https://projects.blender.org/blender/lib-source/src/commit/6fe8cd57d38c2328bf811feb6c4351cad6bd93d3/numpy-1.24.3.tar.gz)) and not yet clear when they will update.

Thanks!

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
