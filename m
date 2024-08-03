From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: unstable-2023-10-18 -> 1.1.0
Date: Sat, 03 Aug 2024 07:17:16 +0000
Message-ID: <303800.c2266606185@nixpkgs.nixlore.dev>
In-Reply-To: <303800@nixpkgs.nixlore.dev>
References: <303800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303800#issuecomment-2266606185
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw should we maybe add recurseForDerivations to namespaces under `llvmPackages`? Currently if something isn't exported from `llvmPackages` directly it's virtually impossible to find

@ofborg build llvmPackages_18.lldbPlugins.llef
