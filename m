From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gotosocial
Date: Fri, 18 Oct 2024 09:31:24 +0000
Message-ID: <348366.c2421967104@nixpkgs.nixlore.dev>
In-Reply-To: <348366@nixpkgs.nixlore.dev>
References: <348366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348366#issuecomment-2421967104
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blakesmith nice catch! [This change](https://go.dev/doc/go1.23#linker) in 1.23 is what's causing the build failure for that dependency.
