From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI does not request review on some prs
Date: Sun, 02 Feb 2025 19:12:15 +0000
Message-ID: <378595.c2629518637@nixpkgs.nixlore.dev>
In-Reply-To: <378595@nixpkgs.nixlore.dev>
References: <378595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378595#issuecomment-2629518637
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > also other packages like proton-ge ( [#378855](https://github.com/NixOS/nixpkgs/pull/378855) ) seem to be affected too.
> 
> This one is odd, the `maintainers.json` is empty.

Hm... but is it odd? It has probably behaved like this for ofborg as well. The PR doesn't cause any rebuilds, it's a straight refactor. So there are no "changed packages" to ping maintainers for.
