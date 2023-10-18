From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-allusive: install manpage, fix meta
Date: Wed, 18 Oct 2023 00:49:03 +0000
Message-ID: <261530.r1683698532@nixpkgs.nixlore.dev>
In-Reply-To: <261530@nixpkgs.nixlore.dev>
References: <261530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261530#pullrequestreview-1683698532
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

manpage shows up correctly in nix-shell!

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [x] executables tested on x86_64-linux (`picom --help` and `picom-trans --help` works, former shows correct version)
- [X] all depending packages build
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

Result of `nixpkgs-review pr 261530` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- picom-allusive

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
