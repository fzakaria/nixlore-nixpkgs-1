From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: set `SSL_CERT_FILE`
Date: Mon, 29 Jul 2024 09:20:19 +0000
Message-ID: <330808.r2204397067@nixpkgs.nixlore.dev>
In-Reply-To: <330808@nixpkgs.nixlore.dev>
References: <330808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330808#pullrequestreview-2204397067
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with https://github.com/scottwillmoore/cloudflare-workers-with-nix. The same issue happens without `SSL_CERT_FILE` as of 3.66.0

Reviewed-by: ryand56 <ryand56@users.noreply.github.com>
