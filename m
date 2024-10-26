From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.password: use crypton, disable scrypt on non-x86
Date: Sat, 26 Oct 2024 11:24:39 +0000
Message-ID: <351305.c2439525870@nixpkgs.nixlore.dev>
In-Reply-To: <351305@nixpkgs.nixlore.dev>
References: <351305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351305#issuecomment-2439525870
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed to work on aarch64-linux and x86_64-linux. Darwin is difficult to test at the moment because we don't have any sort of cache from a Hydra jobset.
