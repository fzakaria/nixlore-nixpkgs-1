From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Sat, 02 Mar 2024 14:09:22 +0000
Message-ID: <289587.c1974805952@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#issuecomment-1974805952
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the attribute for llvm 16 as well. It does not work because there is a large cmake file change in llvm 17, need large effort to make it work for llvm 16...
