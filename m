From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli (aarch64-darwin)
Date: Sun, 02 Jun 2024 14:46:29 +0000
Message-ID: <315667.c2143885921@nixpkgs.nixlore.dev>
In-Reply-To: <315667@nixpkgs.nixlore.dev>
References: <315667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315667#issuecomment-2143885921
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `xcrun` to inputs but then seems to run into https://github.com/NixOS/nixpkgs/issues/261820 when building argon2, which in turn may be fixed by https://github.com/NixOS/nixpkgs/pull/262124.
