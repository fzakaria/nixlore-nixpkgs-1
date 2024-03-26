From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Tue, 26 Mar 2024 19:45:59 +0000
Message-ID: <296237.c2021330883@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#issuecomment-2021330883
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange ofborg-eval not like my commit https://github.com/NixOS/nixpkgs/pull/296237/commits/fb1850c069cfb324f3a43323da740a27a11793f3

but `nix-instantiate --eval --strict lib/tests/misc.nix` return empty list
