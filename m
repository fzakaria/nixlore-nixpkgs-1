From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 12:54:10 +0000
Message-ID: <395147.c2769265231@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769265231
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, because `git-lfs` depends on `asciidoctor` (which depends on `ruby` (which depends on `fetchCargoVendor`))
