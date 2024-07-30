From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (future) mesa: 24.2.0(-rc1) derivation/usage needs attention
Date: Tue, 30 Jul 2024 02:28:13 +0000
Message-ID: <330997.c2257339146@nixpkgs.nixlore.dev>
In-Reply-To: <330997@nixpkgs.nixlore.dev>
References: <330997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330997#issuecomment-2257339146
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not much, but here's my branch:
https://github.com/NixOS/nixpkgs/compare/master...colemickens:nixpkgs:colemickens/mesa-24.2

had to:
* bump mesa
* add rustfmt
* add pyyaml
* bump some rust deps
