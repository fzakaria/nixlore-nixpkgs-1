From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: mark as broken on aarch64-linux, cleanup
Date: Mon, 03 Mar 2025 19:48:15 +0000
Message-ID: <386758.r2655132951@nixpkgs.nixlore.dev>
In-Reply-To: <386758@nixpkgs.nixlore.dev>
References: <386758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386758#pullrequestreview-2655132951
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Question: why using `meta.badPlatform` instead of `meta.broken` or `meta.platforms` ?

Reviewed-by: drupol <drupol@users.noreply.github.com>
