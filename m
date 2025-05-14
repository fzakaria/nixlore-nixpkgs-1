From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Wed, 14 May 2025 19:12:33 +0000
Message-ID: <404775.c2881278481@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2881278481
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee I will take a look into testing it (moving to draft), but why do you think it's broken?
```
$ nix build --file . firefox
$ file ./result/Applications/Firefox.app/Contents/MacOS/firefox
./result/Applications/Firefox.app/Contents/MacOS/firefox: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
$ open result/Applications/Firefox.app
```
This works.
