From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna: fix build on aarch64-darwin
Date: Tue, 30 Jul 2024 21:03:25 +0000
Message-ID: <331080.c2259205595@nixpkgs.nixlore.dev>
In-Reply-To: <331080@nixpkgs.nixlore.dev>
References: <331080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331080#issuecomment-2259205595
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems it changed the indentation completely, was that intentional? I tried to run nixfmt, it seems accepting both versions (yours and the one before). If not necessary, I think we shouldn't create such a big formating change.

Well, I saw CI fail on nixfmt so ran the provided command which produced the second commit.
I don't have an opinion myself either way.
