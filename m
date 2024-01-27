From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:42:33 +0000
Message-ID: <283989.c1912951069@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912951069
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a new version was released in december.

Oh, really? They didn't tag it on GitHub. That would change things.

I went digging around and found this: https://github.com/vgvassilev/cling/blob/v1.0/docs/ReleaseNotes.md. It indicates you can build Cling with LLVM 13.

Somewhat confusingly, the build instructions on [this page](https://root.cern/cling/cling_build_instructions/) mention a LLVM branch called `cling-llvm16` :thinking: 

> do you have any suggestions on a good way to test?

A good start would be to run the full sample Jupyter notebook provided by `xeus-cling`: https://github.com/jupyter-xeus/xeus-cling/blob/main/notebooks/xcpp.ipynb.
