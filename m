From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 17:38:14 +0000
Message-ID: <324489.c2211197309@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211197309
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure what this PR is fixing. rustc seems to use `pkgsBuildBuild.llvmPackages_18.libllvm` which under pkgsLLVM is still linked to libstdc++.
