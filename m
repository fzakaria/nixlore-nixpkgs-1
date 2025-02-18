From: "psyclyx" <psyclyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cljstyle: init at 0.17.642
Date: Tue, 18 Feb 2025 02:18:54 +0000
Message-ID: <381461.c2664457012@nixpkgs.nixlore.dev>
In-Reply-To: <381461@nixpkgs.nixlore.dev>
References: <381461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381461#issuecomment-2664457012
X-GitHub-Login: psyclyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, `rec` and `let` can actually be used interchangeably, so it's best not to use both at the same time. It is recommended to use `let in` only in this case.
> 
> https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec

Ty! Addressed in [4f2c2da](https://github.com/NixOS/nixpkgs/pull/381461/commits/4f2c2da3956c1134b78306bf052be17c037b2cb5).
