From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Failed to find executable TERMINFO
Date: Wed, 12 Nov 2025 22:04:27 +0000
Message-ID: <420903.c3524104611@nixpkgs.nixlore.dev>
In-Reply-To: <420903@nixpkgs.nixlore.dev>
References: <420903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420903#issuecomment-3524104611
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, i can confirm this is indeed no longer an issue! Opening kitty in a nix shell and running the shim now just magically works.
