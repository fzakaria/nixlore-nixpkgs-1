From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] viddy: 1.2.1 -> 1.3.0
Date: Wed, 04 Jun 2025 06:32:50 +0000
Message-ID: <413295.r2895399868@nixpkgs.nixlore.dev>
In-Reply-To: <413295@nixpkgs.nixlore.dev>
References: <413295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413295#pullrequestreview-2895399868
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the explanation. 👍 The diff looks okay to me.

I have a question about why this package sets `RUSTC_BOOTSTRAP`, but that's a separate issue. I've sent a PR to address it: https://github.com/NixOS/nixpkgs/pull/413813

Reviewed-by: kachick <kachick@users.noreply.github.com>
