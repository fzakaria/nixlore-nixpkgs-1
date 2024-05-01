From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 01 May 2024 23:41:00 +0000
Message-ID: <308283.c2089295298@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2089295298
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could also run the targetPlatform binary in a user-mode qemu wrapper? It's very slow but probably enough for just generating the shell auto-completion or man pages.
