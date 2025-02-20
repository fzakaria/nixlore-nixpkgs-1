From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Thu, 20 Feb 2025 08:37:31 +0000
Message-ID: <379534.c2670805108@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2670805108
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that one is expected. In #360151 we added eval warnings if Google doesn't have packages for the platform, which aarch64-linux does not.

The new recurseIntoAttrs is probably exposing this now.

Edit: Actually, it's the emulator, we should be disabling that in the default androidPkgs on aarch64-linux. I'll give that a check.
