From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: use CMake to build
Date: Sun, 09 Jun 2024 12:08:33 +0000
Message-ID: <318512.c2156498084@nixpkgs.nixlore.dev>
In-Reply-To: <318512@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512#issuecomment-2156498084
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `nix build -vL .#pkgsCross.mingwW64.lz4` and `nix build -vL .#lz4` build fine for me
