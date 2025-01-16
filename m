From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_[14-17].lldb: fix build with clang-19
Date: Thu, 16 Jan 2025 05:37:39 +0000
Message-ID: <373938.c2594576669@nixpkgs.nixlore.dev>
In-Reply-To: <373938@nixpkgs.nixlore.dev>
References: <373938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373938#issuecomment-2594576669
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 5 packages failed to build:
> * lldb_17 (llvmPackages_17.lldb)
> * lldb_17.dev (llvmPackages_17.lldb.dev)
> * lldb_17.lib (llvmPackages_17.lldb.lib)
> * llvmPackages_17.lldb-manpages
> * llvmPackages_17.lldbPlugins.llef

these are broken for aarch64-linux on master
https://hydra.nixos.org/build/282839437
https://hydra.nixos.org/build/282800028
https://hydra.nixos.org/build/282752291
