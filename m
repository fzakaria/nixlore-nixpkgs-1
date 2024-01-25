From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gol: init at 0.2.0
Date: Thu, 25 Jan 2024 22:05:07 +0000
Message-ID: <283537.rc1467011520@nixpkgs.nixlore.dev>
In-Reply-To: <283537@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537#discussion_r1467011520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gol/default.nix b/pkgs/applications/gis/gol/default.nix

You'll need to move it to `pkgs/by-name/go/gol/package.nix` for it to actually be exposed as an attribute :)
