From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Thu, 21 Nov 2024 22:13:12 +0000
Message-ID: <357681.c2492453664@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2492453664
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer `otherwise`: `prefer` sounds like a priority thing (cf. `mkOverride` or `hiPrio/loPrio`); `try` sounds too much like error handling, which it isn't; `coalesce` sounds way too complex for what it is and IMO may obfuscate its meaning, especially for non-native English speakers; `unless` might confuse people coming from Perl/Ruby as it's an `if` with an inverted condition there; and `either` confuses my Haskell brain for aforementioned reasons.
