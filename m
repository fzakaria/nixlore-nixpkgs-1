From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add override emacs-noc
Date: Fri, 03 Jan 2025 21:22:04 +0000
Message-ID: <370335.c2569834208@nixpkgs.nixlore.dev>
In-Reply-To: <370335@nixpkgs.nixlore.dev>
References: <370335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370335#issuecomment-2569834208
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you can either 1) not share `~/.emacs.d/eln-cache` or 2) use `(setq native-comp-deferred-compilation nil)` to disable JIT native comp.  For this use case, I do not see the need to disable AOT native comp, i.e., setting `withNativeCompilation = false;`.

Together with the fact that compiling Emacs with AOT native comp disabled is easy, I will close this PR.
