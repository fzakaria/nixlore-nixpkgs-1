From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmetis: drop
Date: Mon, 05 May 2025 09:50:14 +0000
Message-ID: <404321.r2814318775@nixpkgs.nixlore.dev>
In-Reply-To: <404321@nixpkgs.nixlore.dev>
References: <404321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404321#pullrequestreview-2814318775
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Added in 2018, no maintenance on the package since:
https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/applications/science/math/hmetis/default.nix

This looks mostly good, but needs dropping hmetis from `all-packages.nix` to eval.
