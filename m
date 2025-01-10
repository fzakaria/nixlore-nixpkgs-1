From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make pkgs splicedPackages when required
Date: Fri, 10 Jan 2025 02:26:14 +0000
Message-ID: <362499.c2581614955@nixpkgs.nixlore.dev>
In-Reply-To: <362499@nixpkgs.nixlore.dev>
References: <362499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362499#issuecomment-2581614955
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selectively patching splicing into things feels like a never ending workaround. Can't we make mkDerivation itself output splices for each package it generates? Then it would be everywhere by default.
