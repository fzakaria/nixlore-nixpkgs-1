From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Wed, 15 May 2024 15:28:59 +0000
Message-ID: <309788.c2112862026@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2112862026
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309788` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnat14
- gnat14.info
- gnat14.man

  7 packages built:

- fastStdenv (gcc14Stdenv)
- gcc14 (gcc_latest)
- gcc14.info (gcc_latest.info)
- gcc14.man (gcc_latest.man)
- gfortran14
- gfortran14.info
- gfortran14.man
