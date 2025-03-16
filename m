From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.35.0 -> 0.36.0
Date: Sun, 16 Mar 2025 08:02:15 +0000
Message-ID: <389791.c2727251324@nixpkgs.nixlore.dev>
In-Reply-To: <389791@nixpkgs.nixlore.dev>
References: <389791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389791#issuecomment-2727251324
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you remove the llvm version pin from `top-level/all-packages.nix`? `go-llvm` bindings now default to version 19. The build fails on linux because of that.
