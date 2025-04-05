From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 14:51:53 +0000
Message-ID: <396356.c2780790045@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2780790045
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lzo` was added in https://github.com/NixOS/nixpkgs/commit/3ee5c50cdaf55a81436695643c1cd39b61452c93 and had a flag `--with-lzo`. The lzo flag was dropped in https://github.com/NixOS/nixpkgs/commit/775c412e573fa405da130b93363c8f8bc1d9e0b3.
