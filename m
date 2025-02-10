From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 00:59:57 +0000
Message-ID: <380249.c2646709275@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2646709275
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the module, reviews and other commends are appreciated. It is a bit opinionated when it comes to handling secrets, let me know if anything should be changed to better fit in nixpkgs.
Hardening might also need some improvement, but the score is pretty good already:
```
Overall exposure level for umami.service: 3.0 OK 🙂
```

I'll be adding tests tomorrow and then the PR should be complete.

PS: just [deployed this to production](https://github.com/diogotcorreia/dotfiles/commit/8ce5f2bf7b14dfa5a82dccabb3849abee135851b), working perfectly! :)
