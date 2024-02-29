From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Thu, 29 Feb 2024 13:00:48 +0000
Message-ID: <282401.c1971091574@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#issuecomment-1971091574
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested it. Works great on my aarch64 Macbook!
Tried to reproduce the mentioned problems on the Intel Macbook, but the macOS there is so old that Nix regularly breaks there (i guess that's because Nix reflects modern macOS), so i would abandon testing it there.
