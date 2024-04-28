From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 28 Apr 2024 13:03:13 +0000
Message-ID: <306767.c2081478522@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2081478522
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed 3 changes:
- The expression now supports providing the 3 alternative ROM variants.
- I created a `longdescription` to explain how to select a ROM variant and how to provide it.
- I removed the explicitly set `-Og` optimization flag so that the one from `stdenv` is used (defaults to`-O2`)
