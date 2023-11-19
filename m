From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wob: 0.14.2 -> 0.15.1
Date: Sun, 19 Nov 2023 14:05:50 +0000
Message-ID: <268424.c1817865714@nixpkgs.nixlore.dev>
In-Reply-To: <268424@nixpkgs.nixlore.dev>
References: <268424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268424#issuecomment-1817865714
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine for me, but I think we'd want to wait until the 23.11 branch-off before merging. [0.15.0 has this breaking change](https://github.com/francma/wob/releases/tag/0.15):

> Replace inputting colors via stdin with styles in wob.ini

-----

Result of `nixpkgs-review pr 268424` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wob

-----

Result of `nixpkgs-review pr 268424` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wob
