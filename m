From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] wordpress: 6.5.4 -> 6.5.5
Date: Wed, 21 Aug 2024 06:34:26 +0000
Message-ID: <332652.c2301243444@nixpkgs.nixlore.dev>
In-Reply-To: <332652@nixpkgs.nixlore.dev>
References: <332652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332652#issuecomment-2301243444
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smancill Builds fine on both `aarch64-darwin` and `x86_64-darwin`, but I see the `tests` failing?

Result of `nixpkgs-review pr 332652` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wordpress (wordpress6_5)

Result of `nixpkgs-review pr 332652` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wordpress (wordpress6_5)
