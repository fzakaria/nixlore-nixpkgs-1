From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Tue, 09 Apr 2024 05:33:53 +0000
Message-ID: <302495.c2044180434@nixpkgs.nixlore.dev>
In-Reply-To: <302495@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#issuecomment-2044180434
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Aleksanaa, yes, that's why I'm using "main" instead of "sss_code/v0.1.8". As you mentioned, the "sss_code/v0.1.8" is quite old. Additionally, a friend advised me to use "main" because it represents the latest version. Remember, you advised me to change the rev to "sss_code" in package.nix.
> 
> Yes, but `main` is not `0.1.8` as you wrote in the commit message. It is `0.1.8-unstable-2024-03-30`. And three months is not a long time interval. If you encounter a bug or build failure, you should use patches to backport a small part of the commit from main branch. Also using `Cargo.Lock` that is inconsistent with the author's source code will increase the probability of hidden bugs.


@Aleksanaa, if I set the version as "sss-unstable-2024-03-29" or "unstable-2024-03-30", is that sufficient?
