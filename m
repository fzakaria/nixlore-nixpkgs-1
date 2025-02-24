From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: re-enable lld on Darwin
Date: Mon, 24 Feb 2025 20:04:19 +0000
Message-ID: <384832.r2638322225@nixpkgs.nixlore.dev>
In-Reply-To: <384832@nixpkgs.nixlore.dev>
References: <384832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384832#pullrequestreview-2638322225
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That's good to know.

Can we add this dependency only for aarch64-darwin like upstream?

Or should we try adjust the cargo settings to link every arch/platform with `lld`?
