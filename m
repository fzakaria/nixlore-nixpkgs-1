From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.nix: `cannot initialize fsdev 'sa'`
Date: Sat, 30 Nov 2024 12:48:14 +0000
Message-ID: <359782.c2508951818@nixpkgs.nixlore.dev>
In-Reply-To: <359782@nixpkgs.nixlore.dev>
References: <359782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359782#issuecomment-2508951818
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I see why this fails, `NIX_BUILD_TOP` isn't `/build` and I guess I shouldn't have used `/build` in the first place.
Will prepare a patch.
