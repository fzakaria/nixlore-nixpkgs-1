From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Mon, 05 May 2025 11:12:18 +0000
Message-ID: <403721.rc2073253393@nixpkgs.nixlore.dev>
In-Reply-To: <403721.rc2072102392@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.rc2072102392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2073253393
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

You can have the 16 hashes be in a separate `package.nix` file in `by-name`.
