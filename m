From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Sat, 17 Feb 2024 07:00:57 +0000
Message-ID: <288207.r1886487992@nixpkgs.nixlore.dev>
In-Reply-To: <288207@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#pullrequestreview-1886487992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288207` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist

~except for using `graphviz` rather than the one without x, seems fine.~ [edit] `graphviz-nox` is not a python module so that change is needed.
