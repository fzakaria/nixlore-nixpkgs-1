From: "whowatchlist" <whowatchlist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.12.0 -> 4.13.0
Date: Sat, 30 Nov 2024 06:46:27 +0000
Message-ID: <354671.c2508858647@nixpkgs.nixlore.dev>
In-Reply-To: <354671@nixpkgs.nixlore.dev>
References: <354671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354671#issuecomment-2508858647
X-GitHub-Login: whowatchlist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of ldd you don't need cadical at runtime, so nativeBuildInputs may be sufficent. Anyway, hope you get these merged soon.
