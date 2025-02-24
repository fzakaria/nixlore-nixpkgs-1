From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tectonic, tectonic-unwrapped, texpresso: fix build & clean up
Date: Mon, 24 Feb 2025 14:46:06 +0000
Message-ID: <384706.c2678671170@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706#issuecomment-2678671170
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why CI hasn't pinged them already - there are many commits here prefixed with `texpresso`.

It seems to me that the new github "nix-owners" bot is less reliable than the previous ofborg one. I have seen many cases recently that a maintainer is not automatically pinged... I have no idea why.

In any case, I have also tested .tex compile on an aarch64-darwin and all good.
