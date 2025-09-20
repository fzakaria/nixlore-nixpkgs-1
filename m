From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Sat, 20 Sep 2025 05:20:45 +0000
Message-ID: <418861.c3314593827@nixpkgs.nixlore.dev>
In-Reply-To: <418861@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#issuecomment-3314593827
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is against the whole concept of deterministic builds https://github.com/nabijaczleweli/cargo-update/issues/50#issuecomment-331738074 (same maintainer to the package, https://github.com/thecoshman/http/issues/84), do we need such a package in nixpkgs where deterministic builds is one of the core tenets?

Also httplz is has no dependants in nixpkgs.

I vote for removal.
