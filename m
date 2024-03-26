From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs28: add patches to fix security vulnerabilities
Date: Tue, 26 Mar 2024 07:01:06 +0000
Message-ID: <298986.c2019526676@nixpkgs.nixlore.dev>
In-Reply-To: <298986@nixpkgs.nixlore.dev>
References: <298986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298986#issuecomment-2019526676
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some basic test and it looks good.

I think this CI error is not relevant
> error: a 'x86_64-linux' with features {} is required to build '/nix/store/w68f5s1xnf6fm88f8j6hvfsvdra79530-Xresources-Xft.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}

Since it is security-related, let's not wait for the slow CI test "emacs, emacs.passthru.tests, emacs28, emacs28.passthru.tests on aarch64-darwin".
