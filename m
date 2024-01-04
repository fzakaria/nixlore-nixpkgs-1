From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 18:09:36 +0000
Message-ID: <278718.c1877546145@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877546145
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed it looks very related.
Also I think generating the fontcache could avoid this issue, as I was able to fix it by removing the fontcache and generating a new one.
I think it might be feasible to at least add a comment to the docs stating that problems with the fontcache might arise with lualatex.
Would `doc/languages-frameworks/texlive.section.md` be appropriate, if you want I could add a section at the end of the file?
