From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: fix build against mupdf >= 1.25.0
Date: Sat, 12 Apr 2025 08:22:40 +0000
Message-ID: <397905.r2762111916@nixpkgs.nixlore.dev>
In-Reply-To: <397905@nixpkgs.nixlore.dev>
References: <397905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397905#pullrequestreview-2762111916
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell it builds and runs.
Still doesn't bode well introducing ever more complicated patches and workarounds into this package, to keep it running. Maybe we should rather downgrade the mupdf version for this package, or mark it as broken. They're distribution model and release cycles just don't work well with nixpkgs.
