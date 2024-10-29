From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Tue, 29 Oct 2024 12:33:07 +0000
Message-ID: <350085.c2444085164@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2444085164
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diniamo should probably be using `type = with lib.types; either str int;` (which would make it a non-breaking change) to accommodate both versions.

EDIT: maybe adjusting the `default` to be `2` or `"002"` depending of the version of `cfg.package` would be good too.
