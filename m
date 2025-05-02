From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Fri, 02 May 2025 15:52:57 +0000
Message-ID: <398443.c2847565888@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2847565888
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try and open a pull request to add these fixes/workarounds into Nixpkgs if you want

You're certainly welcome if you wish to do so!

> I just wasn't sure what the official protocol is here - whether it's okay to downgrade the bootstrap or not

I would accept that. I'm only the DMD derivation maintainer though, not LDC derivation maintainer, so I can't 100% promise it'll be accepted.

> whether to update the final ldc package all the way to LDC 1.41.0-beta1 or just backport the one fix as part of patches, or wait for a full release - so I wanted to check first.

I think it should be the latest stable version (or any stable version more recent than the current one) with patches on top if necessary but again I'm not a maintainer of the LDC derivation.
