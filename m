From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite, sqlite-analyzer: 3.43.2 -> 3.44.2
Date: Tue, 28 Nov 2023 21:59:28 +0000
Message-ID: <264927.c1830827387@nixpkgs.nixlore.dev>
In-Reply-To: <264927@nixpkgs.nixlore.dev>
References: <264927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264927#issuecomment-1830827387
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`php82` fails `tests/sqlite3_defensive.phpt` with `sqlite-3.44.0`. Will need a backport of https://github.com/php/php-src/commit/2a4775d6a73e9f6d4fc8e7df6f052aa18790a8e9. So far it's only in `php83`.

Let's flip to a draft until it's sorted.
