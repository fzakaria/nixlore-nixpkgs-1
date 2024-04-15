From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 17:45:26 +0000
Message-ID: <304277.r2001812226@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#pullrequestreview-2001812226
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, this PR:

1. Moves the deprecation warning from `lib/options.nix` to `lib/deprecated.nix`.
2. Re-introduces the symbol `mdDoc` exported from `lib`.
3. Removes the symbol from `lib.options`.

The final step is the only one that I think might want to be changed, by adding a `inherit (lib.misc) mdDoc` in `lib/options.nix`. But I'm fine if it doesn't.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
