From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] hashcat: fix darwin build
Date: Tue, 28 Nov 2023 02:54:55 +0000
Message-ID: <270213.c1828981028@nixpkgs.nixlore.dev>
In-Reply-To: <270213@nixpkgs.nixlore.dev>
References: <270213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270213#issuecomment-1828981028
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle merged #270065 (thanks!) could you merge the backport? all checks are green!

Result of `nixpkgs-review pr 270213` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- hashcat
- wifite2
- wifite2.dist

<hr>

Result of `nixpkgs-review pr 270213` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hashcat
