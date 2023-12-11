From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.7.9 -> 1.8.1
Date: Mon, 11 Dec 2023 12:37:35 +0000
Message-ID: <270238.c1849997184@nixpkgs.nixlore.dev>
In-Reply-To: <270238@nixpkgs.nixlore.dev>
References: <270238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270238#issuecomment-1849997184
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are not backported automatically.

However, you can "pin" Nixpkgs to gain access to specific packages from the unstable branch. See https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs

If you're using Nix Flakes to build NixOS, then pinning is easier since you simply have to add the unstable branch as another flake input.
