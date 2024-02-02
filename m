From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: fix build on Darwin, add OpenMP for Darwin
Date: Fri, 02 Feb 2024 14:19:09 +0000
Message-ID: <285772.c1923980794@nixpkgs.nixlore.dev>
In-Reply-To: <285772@nixpkgs.nixlore.dev>
References: <285772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285772#issuecomment-1923980794
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285772` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man

  15 packages built:

- gromacs
- gromacs.dev
- gromacs.man
- gromacsDouble
- gromacsDouble.dev
- gromacsDouble.man
- gromacsDoubleMpi
- gromacsDoubleMpi.dev
- gromacsDoubleMpi.man
- gromacsMpi
- gromacsMpi.dev
- gromacsMpi.man
- gromacsPlumed
- gromacsPlumed.dev
- gromacsPlumed.man
