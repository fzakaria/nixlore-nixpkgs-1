From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libretro.citra.src
Date: Sun, 17 Nov 2024 14:43:06 +0000
Message-ID: <356701.c2481298727@nixpkgs.nixlore.dev>
In-Reply-To: <356701@nixpkgs.nixlore.dev>
References: <356701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356701#issuecomment-2481298727
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately at this point it seems most reasonable to remove this and wait for https://github.com/azahar-emu/azahar to receive a libretro port, i believe

i wouldn't trust substituting lime3ds in because i'm almost certain nixpkgs maintainers will remove that shortly too... which makes sense because the upstream went into archive mode
