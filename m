From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 11:24:51 +0000
Message-ID: <389779.c2726458313@nixpkgs.nixlore.dev>
In-Reply-To: <389779@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#issuecomment-2726458313
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to mention this package in ` pkgs/top-level/python-packages.nix`
via 
```nix 
 manimgl = callPackage ../development/python-modules/manimgl { };
```
in the correct alphabetical place
