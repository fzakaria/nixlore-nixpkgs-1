From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sat, 18 Nov 2023 21:27:31 +0000
Message-ID: <267548.c1817649546@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817649546
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is: why?

Do you mean "why we should bother with configuration distributions"?

> it is more than expected that Emacs distributions will not work with Nixpkgs Emacs framework

I didn't expect that. A lot of people use these frameworks (including me) and having support for them in Nixpkgs would be nice to have. To me this seems like a bug, why would `emacs.pkgs.withPackages` behavior differ for this kind of thing?

Also, this looks like a simple fix: I'm guessing `load-path` for `emacs.pkgs.withPackages` needs to be tweaked somehow, I'm not sure how to do it at this point, didn't have time to look through it. I just hoped that I can get some insight from the maintainers so I can potentially fix it myself.
