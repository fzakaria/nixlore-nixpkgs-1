From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive commands make4ht, tex4ebook fail to process images
Date: Mon, 06 Nov 2023 22:41:03 +0000
Message-ID: <265880.c1796969818@nixpkgs.nixlore.dev>
In-Reply-To: <265880@nixpkgs.nixlore.dev>
References: <265880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265880#issuecomment-1796969818
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @xworld21, this must have been fixed by the recent changes to scripts packaging? Is this is a wontfix for 23.05?

The `rungs` script should work now on unstable, I see listed among the binaries on https://search.nixos.org/packages?channel=unstable&show=texlive.combined.scheme-medium

However `tidy` is most likely an external dependency that must be added to the path via `postFixup`.
