From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Sun, 02 Mar 2025 19:03:25 +0000
Message-ID: <386401.c2692861276@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-2692861276
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra currently errors out with a 500. I can't check it.

Hydra doesn’t build this anyway, as it is unfree.

> The issue is in the SpiderMonkey 128.5.0 build process, which is a dependency of DaVinci Resolve through the appimage-run chain

Indeed…that makes it not a davinci-resolve problem, unless it’s some override we do. Consider opening an issue about the drv that is actually failing.

---

I cannot reproduce on latest nixos-unstable (303bd8071377433a2d8f76e684ec773d70c5b642) with x86_64-linux anyway, so closing. Feel free to reopen if you believe this is in error.
