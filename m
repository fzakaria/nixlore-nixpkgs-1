From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Fri, 06 Sep 2024 20:20:00 +0000
Message-ID: <339117.c2334753095@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2334753095
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test the setup hook of pytest for Python 2 (PyPy is still supporting Python2, and will continue to support it): @ofborg build pypy2Packages.six

(FWIW although PyPy2 will of course continue to be packaged, I’m quite sure `python2-modules` will go away as soon as the new GIMP comes out and I figure out how to get resholve onto the C++ OSH. resholve would be a more relevant test here.)
