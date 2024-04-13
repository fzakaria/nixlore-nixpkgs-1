From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Sat, 13 Apr 2024 00:22:26 +0000
Message-ID: <291705.r1998770857@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#pullrequestreview-1998770857
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I'm a tad concerned about removing the `passthru.cudaPackages` bits, but I wasn't able to find any usages in nixpkgs in my cursory search.

Reviewed-by: samuela <samuela@users.noreply.github.com>
