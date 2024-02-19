From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.9.0+463 -> 2023.12.1+402
Date: Mon, 19 Feb 2024 22:51:29 +0000
Message-ID: <289393.c1953247063@nixpkgs.nixlore.dev>
In-Reply-To: <289393@nixpkgs.nixlore.dev>
References: <289393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289393#issuecomment-1953247063
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that the lsb-release is not a dependency, so I removed it. It was a remainder of my attempt to fix the lack of `/etc/os-release` in the build sandbox.
