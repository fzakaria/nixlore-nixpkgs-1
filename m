From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2505: mention nvidia package change, add warning to Sway
Date: Sat, 11 Jan 2025 07:31:27 +0000
Message-ID: <371728.c2585132183@nixpkgs.nixlore.dev>
In-Reply-To: <371728@nixpkgs.nixlore.dev>
References: <371728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371728#issuecomment-2585132183
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have located the bug: the arguments to `lib.versionOlder` are the wrong way around.
