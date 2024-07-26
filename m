From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python{311,312}Packages: restore recurseIntoAttrs for package sets
Date: Fri, 26 Jul 2024 15:57:42 +0000
Message-ID: <330205.c2253051880@nixpkgs.nixlore.dev>
In-Reply-To: <330205@nixpkgs.nixlore.dev>
References: <330205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330205#issuecomment-2253051880
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also need to readd it to `pkgs/top-level/coq-packages.nix` (for `coqPackages`), missed this in 4640ede492f5
