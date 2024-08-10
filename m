From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.21.1 -> 0.21.3
Date: Sat, 10 Aug 2024 10:56:24 +0000
Message-ID: <333488.c2281010043@nixpkgs.nixlore.dev>
In-Reply-To: <333488@nixpkgs.nixlore.dev>
References: <333488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333488#issuecomment-2281010043
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have branch with the necessary update ready. I can confirm it fixes build failure with cargo-generate too.

Now I'm making sure all downstream packages which depend on libgit2 are compiling. Once I have results I will submit the PR.
