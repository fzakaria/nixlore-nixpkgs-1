From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: `allowUnreproducibleOptimizations` nixpkgs config option
Date: Sun, 01 Sep 2024 13:45:23 +0000
Message-ID: <330124.c2323346883@nixpkgs.nixlore.dev>
In-Reply-To: <330124@nixpkgs.nixlore.dev>
References: <330124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330124#issuecomment-2323346883
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's different. `impureUseNativeOptimizations` adds compilation flags like `-march=native`.
What @Pandapip1 proposed is to add option to enable profile-guided optimizations.
