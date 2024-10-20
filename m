From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikey not recognised by gpg
Date: Sun, 20 Oct 2024 21:14:52 +0000
Message-ID: <349249.c2425226525@nixpkgs.nixlore.dev>
In-Reply-To: <349249@nixpkgs.nixlore.dev>
References: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249#issuecomment-2425226525
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this was sure disappointing after *just* having switched back to using pcscd + `disable-ccid`.

I opened an issue on CCID to try to get to the bottom of this, because, the workaround is easy, but I'd like to at least be able to pretend I understand what's going on: https://github.com/LudovicRousseau/CCID/issues/146
