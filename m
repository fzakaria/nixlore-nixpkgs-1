From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt1: remove
Date: Fri, 07 Mar 2025 11:59:54 +0000
Message-ID: <387745.r2667054190@nixpkgs.nixlore.dev>
In-Reply-To: <387745@nixpkgs.nixlore.dev>
References: <387745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387745#pullrequestreview-2667054190
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval fails in nixfmt-tree:
```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "treefmt2" at /nix/store/qgdcazqs1w3bijqwij0xw714li1gjsiq-source/pkgs/by-name/ni/nixfmt-tree/package.nix:7, did you mean "treefmt"?'
