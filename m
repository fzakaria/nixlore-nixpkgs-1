From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garage_0_8: 0.8.4 -> 0.8.5, garage_0_9: 0.9.0 -> 0.9.1
Date: Thu, 18 Jan 2024 03:07:29 +0000
Message-ID: <281572.c1897701768@nixpkgs.nixlore.dev>
In-Reply-To: <281572@nixpkgs.nixlore.dev>
References: <281572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281572#issuecomment-1897701768
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked 0.8 as broken on Darwin. If someone desired they could dig up all the patches and get them to apply, but I'd prefer to encourage people to upgrade instead.

Result of `nixpkgs-review pr 281572` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- garage_0_8 (garage_0_8_5)

  1 package built:

- garage (garage_0_9 ,garage_0_9_1)

-----

Result of `nixpkgs-review pr 281572` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- garage_0_8 (garage_0_8_5)

  1 package built:

- garage (garage_0_9 ,garage_0_9_1)

-----

Result of `nixpkgs-review pr 281572` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- garage (garage_0_9 ,garage_0_9_1)
- garage_0_8 (garage_0_8_5)

-----

Result of `nixpkgs-review pr 281572` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- garage (garage_0_9 ,garage_0_9_1)
- garage_0_8 (garage_0_8_5)
