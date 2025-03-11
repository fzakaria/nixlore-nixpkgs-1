From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: build modernize and gofix binaries
Date: Tue, 11 Mar 2025 15:40:11 +0000
Message-ID: <388985.c2714811903@nixpkgs.nixlore.dev>
In-Reply-To: <388985@nixpkgs.nixlore.dev>
References: <388985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388985#issuecomment-2714811903
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gotools is the correct package for those https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/gotools/package.nix

gopls is a separate Go module, these tools can't be built as part of gotools.
