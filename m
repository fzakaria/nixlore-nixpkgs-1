From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sat, 13 Apr 2024 10:45:42 +0000
Message-ID: <295107.rc1563945921@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1563945921
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/basalt-monado/default.nix b/pkgs/applications/graphics/basalt-monado/default.nix

Oh I should have been a little more precise. So we can keep this package in `pkgs/by-name` we just add a callPackage to `all-packages.nix` that will override the automatic invocation.

See this package as an example: https://github.com/NixOS/nixpkgs/pull/302517
