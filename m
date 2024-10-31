From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: use btrfs mkswapfile if possible
Date: Thu, 31 Oct 2024 22:51:16 +0000
Message-ID: <340715.c2450982246@nixpkgs.nixlore.dev>
In-Reply-To: <340715@nixpkgs.nixlore.dev>
References: <340715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340715#issuecomment-2450982246
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to check if the nixos config support btrfs filesystem, avoid add redundent btrfs tools in ext4 only system
