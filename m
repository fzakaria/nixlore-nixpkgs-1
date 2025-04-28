From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Mon, 28 Apr 2025 20:37:05 +0000
Message-ID: <398443.c2836511065@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2836511065
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dukc

> Oh, yesterday I thought this war a pull request waiting for a review, but it is an issue instead.

I can try and open a pull request to add these fixes/workarounds into Nixpkgs if you want. I just wasn't sure what the official protocol is here - whether it's okay to downgrade the bootstrap or not, and whether to update the final `ldc` package all the way to LDC 1.41.0-beta1 or just backport the one fix as part of `patches`, or wait for a full release - so I wanted to check first. (Also, I've only figured out the necessary changes for the LDC side of things so far, not DMD, since that's `broken` on macOS right now.)
