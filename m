From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjay: drop
Date: Sun, 25 May 2025 14:30:34 +0000
Message-ID: <410813.r2866860661@nixpkgs.nixlore.dev>
In-Reply-To: <410813@nixpkgs.nixlore.dev>
References: <410813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410813#pullrequestreview-2866860661
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add an alias into `pkgs/top-level/aliases.nix` that throw an error. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#deprecatingremoving-packages for more details
