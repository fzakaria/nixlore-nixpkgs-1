From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msieve: unbreak on GCC 14
Date: Sun, 23 Mar 2025 21:19:51 +0000
Message-ID: <392185.r2708808577@nixpkgs.nixlore.dev>
In-Reply-To: <392185@nixpkgs.nixlore.dev>
References: <392185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392185#pullrequestreview-2708808577
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't test it, but the patch looks reasonable.  `gzFile` is an alias for `void *`.

Reviewed-by: roconnor <roconnor@users.noreply.github.com>
