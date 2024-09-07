From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 12:03:29 +0000
Message-ID: <330595.c2335165839@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2335165839
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the author of package generation for GNU ELPA @ttuegel and MELPA @bendlas, could you provide some context?

Whew, that's been a minute ... so when I rewrote the melpa updater, it was mainly because it was very unreliable and slow. I did it in elisp, because a) I don't know enough haskell to have fun debugging it and b) I wanted to maximize the chance of its users being able to hack on it in a language they're fluent in (seems to have been working so far).

I did originially want to tackle elpa and org packages as well, but those sets are tiny compared to melpa - hence did't have the same problems, and since my PR solved the immediate problem, [it got merged for just melpa](https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-487986860).

Not a fan of python any more, FWIW
