From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 10:38:43 +0000
Message-ID: <392308.rc2009073312@nixpkgs.nixlore.dev>
In-Reply-To: <392308.r2708522628@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev> <392308.r2708522628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#discussion_r2009073312
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

You're defining a new package in `by-name`; you don't need any new definitions in `all-packages.nix`.
