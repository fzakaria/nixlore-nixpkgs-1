From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Tue, 15 Oct 2024 23:16:39 +0000
Message-ID: <348791.c2415326959@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-2415326959
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried `pkgsCross.arm-embedded.buildPackages.clang-tools`
