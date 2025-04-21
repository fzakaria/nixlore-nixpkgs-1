From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: 0.9.34 -> 0.9.36
Date: Mon, 21 Apr 2025 18:35:15 +0000
Message-ID: <399667.r2781973021@nixpkgs.nixlore.dev>
In-Reply-To: <399667@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667#pullrequestreview-2781973021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should be `python313Packages.pymediainfo: fix build`

Can we use `dependencies` rather than `propagatedBuildInputs` in `pkgs/applications/graphics/rapid-photo-downloader/default.nix`?
