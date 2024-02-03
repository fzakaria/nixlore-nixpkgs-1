From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.0 -> 4.1.1
Date: Sat, 03 Feb 2024 12:18:50 +0000
Message-ID: <285539.c1925306447@nixpkgs.nixlore.dev>
In-Reply-To: <285539@nixpkgs.nixlore.dev>
References: <285539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285539#issuecomment-1925306447
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should we handle this on 23.11 which is currently using 4.0.2? [4.1.0](https://github.com/sylabs/singularity/releases/tag/v4.1.0) seems big but overall reasonable. Backporting the deps upgrades independently is probably going to require some manual work and might not be straightforward.
