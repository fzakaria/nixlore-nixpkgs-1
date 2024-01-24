From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libunwind: fixes for exotic platforms
Date: Wed, 24 Jan 2024 18:52:30 +0000
Message-ID: <278817.c1908731328@nixpkgs.nixlore.dev>
In-Reply-To: <278817@nixpkgs.nixlore.dev>
References: <278817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278817#issuecomment-1908731328
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, referring to the `-mno-outline-atomics` change? I must not have looked at aarch64 static musl, yes if that works we can add an additional isStatic check for that flag.
