From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.triton-bin (nixpkgs-unstable)
Date: Sun, 27 Oct 2024 18:30:58 +0000
Message-ID: <351717.c2440128814@nixpkgs.nixlore.dev>
In-Reply-To: <351717@nixpkgs.nixlore.dev>
References: <351717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351717#issuecomment-2440128814
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running `git bisect` to find the problematic commit. Note that the last time I updated my nixpkgs revision, python 3.12 was not supported by `triton-bin` yet. I am running `git bisect` on the `python311Packages.triton-bin` derivation, which exhibits the same problem as `python312Packages.triton-bin` right now. I'll edit this message once I'm done.

Edit: see next comment
