From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola-voices: extract from mbrola, allow language selection
Date: Wed, 24 Jul 2024 15:12:35 +0000
Message-ID: <329650.c2248271379@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650#issuecomment-2248271379
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kept as a fixed-output derivation to limit "duplicates"

I wonder if it's worth the effort to make the default one a FOD again.

For the files that often remain in people's closures.  I think it could make a significant difference for some people, unless they have `nix.settings.auto-optimise-store = true;` or filesystem-level deduplication.
