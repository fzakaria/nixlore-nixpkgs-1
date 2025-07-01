From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Tue, 01 Jul 2025 14:00:13 +0000
Message-ID: <421510.c3024150563@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510#issuecomment-3024150563
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken as `pkgs/by-name/ap/apple-sdk/common/plists.nix` and `pkgs/build-support/make-darwin/bundle/write-darwin-bundle.nix` uses `lib.generators.toPlist` without `escape = true`.

I'd suggest to change the default but want an acknowledge from your side :) @NixOS/darwin-core I don't know rebuild amount of such a change.
