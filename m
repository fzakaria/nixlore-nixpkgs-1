From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: Remove dependency on e2fsprogs
Date: Wed, 02 Jul 2025 10:31:15 +0000
Message-ID: <420658.c3027331028@nixpkgs.nixlore.dev>
In-Reply-To: <420658@nixpkgs.nixlore.dev>
References: <420658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420658#issuecomment-3027331028
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to remove https://github.com/NixOS/nixpkgs/blob/36030ba7fe645eb3c974e69bf883e0fc79c2e6ef/pkgs/by-name/e2/e2fsprogs/package.nix#L20-L26 or else the override results in an eval failure
