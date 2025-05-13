From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021_11_0: fix static builds
Date: Tue, 13 May 2025 17:28:38 +0000
Message-ID: <405670.c2877403837@nixpkgs.nixlore.dev>
In-Reply-To: <405670@nixpkgs.nixlore.dev>
References: <405670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405670#issuecomment-2877403837
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch does successfully apply via `patch --ignore-whitespace` but as far as I can tell there isn't an option to configure `fetchpatch` to similarly ignore whitespace.

You could probably set `patchFlags = [ "--ignore-whitespace" ]` in the mkDerivation call.
