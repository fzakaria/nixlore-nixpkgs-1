From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: newt-0.52.24 on darwin
Date: Mon, 09 Sep 2024 12:16:33 +0000
Message-ID: <340728.c2337965648@nixpkgs.nixlore.dev>
In-Reply-To: <340728@nixpkgs.nixlore.dev>
References: <340728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340728#issuecomment-2337965648
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yea, that's why I wondered, too.
> Maybe something else changed to fix it?

Yes most likely. You are building against master when you do `nix build github:NixOS/nixpkgs/master#newt`, so it works in master. Doesn't work in `24.05`. Would be interesting to see whether it works in unstable.
