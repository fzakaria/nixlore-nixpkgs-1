From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mark 24.11 as unmaintained
Date: Tue, 01 Jul 2025 13:03:13 +0000
Message-ID: <421486.c3023933179@nixpkgs.nixlore.dev>
In-Reply-To: <421486@nixpkgs.nixlore.dev>
References: <421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421486#issuecomment-3023933179
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken as `pkgs/by-name/ap/apple-sdk/commn/plists.nix` and `pkgs/build-support/make-darwin/bundle/write-darwin-bundle.nix` uses `lib.generators.toPlist` without `escape = true`. I'd suggest to change the default but want an acknowledge from your side :) @NixOS/darwin-core
