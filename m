From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on other platforms
Date: Fri, 24 May 2024 08:45:43 +0000
Message-ID: <312617.c2128963719@nixpkgs.nixlore.dev>
In-Reply-To: <312617@nixpkgs.nixlore.dev>
References: <312617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312617#issuecomment-2128963719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais ncurses is failing, right? I guess a lot of the package set will be broken, but there's no requirement to build the host llvmPackages for the `pkgsLLVM` stdenv.
