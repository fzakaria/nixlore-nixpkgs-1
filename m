From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Tue, 01 Jul 2025 15:28:45 +0000
Message-ID: <420916.c3024523354@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#issuecomment-3024523354
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pymatgen` Darwin failure (sandbox=relaxed):

`test_timer_10_2_7` fails with ` RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]` after it tries to fetch and use `'images/matplotlib.pdf'`.Let's disable this one on Darwin.
