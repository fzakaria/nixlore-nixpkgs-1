From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: {target->host}Platform non-compiler-ish packages
Date: Fri, 17 Nov 2023 08:07:28 +0000
Message-ID: <267229.c1815907936@nixpkgs.nixlore.dev>
In-Reply-To: <267229@nixpkgs.nixlore.dev>
References: <267229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267229#issuecomment-1815907936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This is a treewide PR at high risk of accruing merge conflicts.
- This PR has one non-author approval.
- Ofborg has verified that this causes zero rebuilds.
  - I have also confirmed that it does not affect eval for `pkgs.tests.cross.sanity`

Considering all of the above, I am going to self-merge this PR.
