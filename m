From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 12:05:54 +0000
Message-ID: <394068.c2930358279@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2930358279
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the info.

Looking at the logs you sent, you might have accidentally removed the `hash` from `src` instead of `cargoDeps`.

You don't have to send the part where it prints the entire certificate, only the part where it say that it was able to read it successfully or it got permission denied.

Btw a "fix" for unreadable certs (https://github.com/NixOS/nixpkgs/pull/401942) was merged into staging-next, so keep an eye out for that: https://github.com/NixOS/nixpkgs/pull/412425
(25.05 will probably only get this fix in a later staging-25.05-next cycle...)

But maybe it's not fixed by it, since your problems seem a little bit more nuanced that that...
In any case, once you send the logs, maybe I can figure something out.
