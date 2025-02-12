From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Wed, 12 Feb 2025 02:13:42 +0000
Message-ID: <371032.c2652487818@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2652487818
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bdesham Is it impossible to change those settings with `tls >= 2.0`? It would be annoying if we had to carry tls < 2.0 just because default settings changed in tls >= 2.0…

@sternenseemann Good idea. I have published pinboard-notes-backup 1.0.7 to Hackage that should support any version of `tls`. Once this new version has been pulled in, this package will no longer need `doJailbreak`.
