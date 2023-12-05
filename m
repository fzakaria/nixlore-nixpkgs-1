From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.44 -> 0.4.3
Date: Tue, 05 Dec 2023 13:46:42 +0000
Message-ID: <272219.c1840825443@nixpkgs.nixlore.dev>
In-Reply-To: <272219@nixpkgs.nixlore.dev>
References: <272219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272219#issuecomment-1840825443
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> P.s. I wanted to ask your opinion on rebasing from `gcc` to `tcc`? Would this be desirable? If so I can take a look at the code (for a later PR).

If you're talking about the wrapper, I think we should stick to gcc for the optimizations.
We really need ``vlang-unwrapped`` so we can have a wrapper like this for default and the option of having the regular unwrapped executables untouched.
