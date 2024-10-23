From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4{,d,v}: upgrade, use GitHub as a mirror
Date: Wed, 23 Oct 2024 00:45:55 +0000
Message-ID: <350557.c2430574257@nixpkgs.nixlore.dev>
In-Reply-To: <350557@nixpkgs.nixlore.dev>
References: <350557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350557#issuecomment-2430574257
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> making these packages reliably available (because they're unfree and don't get cached)

This only seems to be true for `p4d`.  `p4v` is `unfreeRedistributable` and `p4` is free.
