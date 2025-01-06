From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Mon, 06 Jan 2025 15:47:56 +0000
Message-ID: <351032.r2532425353@nixpkgs.nixlore.dev>
In-Reply-To: <351032@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#pullrequestreview-2532425353
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Non-blocking suggestion to help any future reviewers of the code.

I'm happy with this method or copying results from `buildPackages`. Emulation methods are fun but as discussed in the other issue require an excessively large closure and can be brittle.

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
