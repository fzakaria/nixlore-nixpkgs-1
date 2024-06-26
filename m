From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Wed, 26 Jun 2024 03:42:36 +0000
Message-ID: <319160.c2190495832@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2190495832
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note this apparently introduces a regression in linux builds with clang with LTO enabled:

I was expecting a new release with it but it's been fixed without such ceremony, so I picked the patch up.

Also didn't get any response to the reproducibility patch so resent it by e-mail, let's see how that one goes.. This PR was only waiting for the clang fix, so marked as ready again.
