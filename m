From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Mon, 28 Apr 2025 11:58:20 +0000
Message-ID: <402297.c2835009525@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-2835009525
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRADLE_OPTS does not work for me at all, even with a fresh daemon. As a workaround, it's easy enough to do `gradle $GRADLE_OPTS ...` but we should have a proper gradle that "just works" for android purposes.

Either that or our gradle should be (optionally) fhsenv'd so that it can run the downloaded aapt binaries (or whatever else there might be).

What do you think of the proposed solutions?

cc @NixOS/android btw.; didn't know that was a thing.
