From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 23.12.0 -> 24.5.0
Date: Tue, 28 May 2024 00:10:30 +0000
Message-ID: <311466.c2134159586@nixpkgs.nixlore.dev>
In-Reply-To: <311466@nixpkgs.nixlore.dev>
References: <311466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311466#issuecomment-2134159586
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. To reduce mental load. Keeping packages with multiple competing standards is a pain in the head.
2. In particular, `smplayer` would not be auto-migrated, since it does not follow the by-name rules (namely, it uses `qt6.callPackage` instead of `callPackage`).
3. The commits can be seen individually even in that poor GitHub web interface.
