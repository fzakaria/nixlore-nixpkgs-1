From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gpodder-3.11.4
Date: Mon, 22 Jul 2024 15:18:00 +0000
Message-ID: <328584.c2243216636@nixpkgs.nixlore.dev>
In-Reply-To: <328584@nixpkgs.nixlore.dev>
References: <328584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328584#issuecomment-2243216636
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed here, but it's not part of a release: https://github.com/gpodder/gpodder/pull/1571

So nixpkgs should either use python3.11 for this package or use the latest master rev.
