From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove orphaned buildGoPackage deps.nix files
Date: Sat, 06 Jul 2024 17:48:56 +0000
Message-ID: <325068.c2211831109@nixpkgs.nixlore.dev>
In-Reply-To: <325068@nixpkgs.nixlore.dev>
References: <325068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325068#issuecomment-2211831109
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For future reference how did you query for these?

I just grepped for `goPackagePath`, but you could have grepped `go2nix` as well (though that would've missed `consul-alerts`).

What made it easier was the fact that using `deps.nix` for go is deprecated, so there was not too many things to check, because most were already removed.
