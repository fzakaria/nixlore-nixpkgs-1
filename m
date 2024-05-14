From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: 2.8.9 -> 2.12.0
Date: Tue, 14 May 2024 14:17:08 +0000
Message-ID: <310680.c2110365470@nixpkgs.nixlore.dev>
In-Reply-To: <310680@nixpkgs.nixlore.dev>
References: <310680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310680#issuecomment-2110365470
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pushing a quick patch that overrides the setting from the `test_defs.sh` run and uses the kernel version to determine whether to patch the `ethtool_puts` function. Compilations for 6.6, 6.8 and 6.9 succeed now. Not an expert though so feel free to adopt this PR.
