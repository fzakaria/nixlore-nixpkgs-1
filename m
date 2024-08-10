From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hkdf: drop
Date: Sat, 10 Aug 2024 00:22:01 +0000
Message-ID: <330769.c2278904034@nixpkgs.nixlore.dev>
In-Reply-To: <330769@nixpkgs.nixlore.dev>
References: <330769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330769#issuecomment-2278904034
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After engaging with upstream, it looks like they’re actively maintaining `spake2` again; the current unstable version has moved off `hkdf` to `cryptography` and also dropped the `six` dependency. We should probably wait for an official release, but it should be possible to drop `hkdf` after that.
