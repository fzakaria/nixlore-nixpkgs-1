From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Sat, 21 Jun 2025 20:00:13 +0000
Message-ID: <398611.c2993747157@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611#issuecomment-2993747157
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, this works modulo and additional lists.sort (and assuming that the function implemented by the switch is nondecreasing, which is always the case in practice), c.f., https://github.com/NixOS/nixpkgs/pull/418179
