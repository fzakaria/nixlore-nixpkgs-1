From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove with lib usage
Date: Thu, 24 Jul 2025 14:33:18 +0000
Message-ID: <413393.c3113711650@nixpkgs.nixlore.dev>
In-Reply-To: <413393@nixpkgs.nixlore.dev>
References: <413393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413393#issuecomment-3113711650
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fine by me, although I would prefer if inherit (lib) mkIf mkMerge; was removed as well, even though it will cause many formatting changes.

Fwiw if we ever do this, please make sure __upfront__ that this will not mess up `git-blame` too much with `git-blame-ignore-revs`.

Because I think it's actually valuable to see what the _actual_ last change on a line was.
