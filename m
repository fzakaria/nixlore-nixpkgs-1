From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sat, 18 Nov 2023 22:14:00 +0000
Message-ID: <267548.c1817662512@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817662512
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean "why we should bother with configuration distributions"?

Yes. Are they Nixpkgs-friendly to begin with? They have a stable API to work with?

> I didn't expect that.

Why not? Nixpkgs does a lot of heavy patching and dark magic in order to provide an useful experience for simple things as commandline compilers.
Powerful text editors are way harder than this, with a lot of intermediate state (env vars, dotfiles, internal package managers...).

> A lot of people use these frameworks (including me) and having support for them in Nixpkgs would be nice to have.

In practical terms, how much Nixpkgs should do in order to provide nice support for the [plethora of starter kits](https://github.com/emacs-tw/awesome-emacs#starter-kit)?
And who is interested in doing this?
