From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing extra tools for Ark in Plasma 6
Date: Mon, 13 May 2024 12:12:43 +0000
Message-ID: <311240.c2107413107@nixpkgs.nixlore.dev>
In-Reply-To: <311240@nixpkgs.nixlore.dev>
References: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-2107413107
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm not this package's maintainer; the commit you saw was a tree-wide auto generated change adding the `meta.mainProgram` attribute to packages where it was missing & trivial to add. I'll unsubscribe from this thread.

Note that the `ark` package does have maintainers set, they're just not set in the file itself (you can get them by doing e.g. `nix-instantiate --eval --strict -A kdePackages.ark` in a nixpkgs checkout's root). Alternatively, take a look at the [CODEOWNERS](https://github.com/NixOS/nixpkgs/blob/062ca2a9370a27a35c524dc82d540e6e9824b652/.github/CODEOWNERS#L189) file which also has entries for that subdirectory.
