From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 25 May 2025 02:34:27 +0000
Message-ID: <265735.c2907566762@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#issuecomment-2907566762
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pypdfium2` has now also been packaged non-`bin` apparently in PR:
> 
> * [python3Packages.pypdfium2: init at 4.30.1 #374461](https://github.com/NixOS/nixpkgs/pull/374461)
> 
> That might simplify things here, not sure if we still should package `-bin` or not.

Decoupling the binaries is probably a good idea for distro packaging.
Unfortunately, it looks like they again tried to hack pypdfium2's `setupsrc`. I would prefer if they could change to caller-provided data files, see https://github.com/NixOS/nixpkgs/pull/374461/files#r2106065714
