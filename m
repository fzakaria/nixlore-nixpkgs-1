From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove python = python3
Date: Fri, 09 May 2025 14:10:44 +0000
Message-ID: <405470.rc2081774684@nixpkgs.nixlore.dev>
In-Reply-To: <405470.patch.03432cd21822@nixpkgs.nixlore.dev>
References: <405470@nixpkgs.nixlore.dev> <405470.patch.03432cd21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405470#discussion_r2081774684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

`python` in this file is the scoped python version in the package set. It doesn't make sense to change it.
