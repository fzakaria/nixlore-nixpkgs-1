From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: 2.8.9 -> 2.12.0
Date: Tue, 14 May 2024 21:19:07 +0000
Message-ID: <310680.c2111159134@nixpkgs.nixlore.dev>
In-Reply-To: <310680@nixpkgs.nixlore.dev>
References: <310680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310680#issuecomment-2111159134
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave expanding the patch a go following the same pattern, but for older kernel versions. I can't use nixpkgs-review due to low memory, but `nix build` with the following vanilla versions work:

- 4.19
- 5.10
- 5.15
- 6.6
- 6.8
- 6.9
