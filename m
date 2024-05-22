From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Wed, 22 May 2024 12:12:29 +0000
Message-ID: <313628.c2124641774@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#issuecomment-2124641774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A concrete but minor problem is that because https://github.com/NixOS/nixfmt/pull/201 (and potentially more like that) isn't merged yet (and more cases could exist), not all empty lines are preserved as the RFC specified. So formatting with the current version "loses" a bit of information
