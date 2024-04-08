From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: Split outputs to reduce closure size
Date: Mon, 08 Apr 2024 17:15:29 +0000
Message-ID: <302351.c2043270370@nixpkgs.nixlore.dev>
In-Reply-To: <302351@nixpkgs.nixlore.dev>
References: <302351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302351#issuecomment-2043270370
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests seem to pass; I'll mark this PR as ready for review. This is my first time working on code that a lot of packages depend on, so any feedback and comments are appreciated.

I have used this successfully locally for Agda development with Neovim + [cornelis](https://github.com/isovector/cornelis).  Can anyone who uses `emacsPackages.agda-mode` and/or `vimPackages.vim-agda` confirm that I didn't break editor integration?

> I believe I very much like this, thank you for your work :-), but can probably only test on Saturday.

Thank you, I'd appreciate that a lot!
