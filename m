From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim_lk: failed to parse output of nix-prefetch-git
Date: Mon, 24 Feb 2025 22:29:06 +0000
Message-ID: <383283.c2679808520@nixpkgs.nixlore.dev>
In-Reply-To: <383283@nixpkgs.nixlore.dev>
References: <383283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383283#issuecomment-2679808520
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you already have or can generate a `nimble.lock` file then you can also make a `nim_builder` compatible json with https://github.com/daylinmorgan/nnl.

This is what I use to generate the `lock.json` for [nimlangserver](https://github.com/NixOS/nixpkgs/blob/bcb6119e0c9afc2360ad7a4765dec8f4de09339b/pkgs/by-name/ni/nimlangserver/package.nix#L12) which uses some of the status-im packages as well.
