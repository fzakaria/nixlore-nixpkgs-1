From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sat, 15 Feb 2025 22:27:24 +0000
Message-ID: <381668.c2661129850@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2661129850
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I have to say, on a 2nd thought that I think the current state of `nix search tectonic tex` is very good:

```
* legacyPackages.x86_64-linux.biber-for-tectonic (2.17)
  Backend for BibLaTeX

* legacyPackages.x86_64-linux.tectonic (0.15.0)
  Tectonic TeX/LaTeX engine, wrapped with a compatible biber

* legacyPackages.x86_64-linux.tectonic-unwrapped (0.15.0)
  Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive
```

And if the 2 commits at question will change that (not sure to what at the moment), then I think I'd object them. I'm not sure because I just checked with `nix search . tectonic tex` on a checkout of this PR and got the same result.

Either way, I think what's good in the current `nix search` results is that the non-trivial `biber` - `tectonic` match and how it makes it clear that matching those is not trivial, without delving too much into details. Also, it is very clear for the user what kind of options they have.
