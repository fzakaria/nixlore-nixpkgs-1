From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cheetah3: 3.3.3 -> 3.3.3.post1
Date: Thu, 29 Feb 2024 18:02:24 +0000
Message-ID: <292239.c1971673564@nixpkgs.nixlore.dev>
In-Reply-To: <292239@nixpkgs.nixlore.dev>
References: <292239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292239#issuecomment-1971673564
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292239` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mongodb (mongodb-6_0)
- mongodb-5_0

  7 packages built:

- mongodb-4_4
- python311Packages.cheetah3
- python311Packages.cheetah3.dist
- python312Packages.cheetah3
- python312Packages.cheetah3.dist
- sabnzbd
- sickgear

Failure is due to my machine lacking avx or whatever (SIGILL).
