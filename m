From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Tue, 30 Jul 2024 04:49:42 +0000
Message-ID: <330595.c2257455554@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2257455554
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no comment on the code as-is. I'm commenting on the overall state/implementation of  Emacs updaters.

I've also been interested to rewrite our generators, but in type-annotated Python.
Very few contributors are actually competent elisp developers (myself included), and these updaters are somewhat nontrivial.
My main concern with a new implementation, as @jian-lin also alludes to, comes down to who is able to maintain it.
