From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove file-wide `with lib;` uses in nixos/modules/programs
Date: Mon, 13 May 2024 08:42:38 +0000
Message-ID: <304773.c2106988499@nixpkgs.nixlore.dev>
In-Reply-To: <304773@nixpkgs.nixlore.dev>
References: <304773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304773#issuecomment-2106988499
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke zsh, which probably wasn't part of a VM test. Fixed in https://github.com/NixOS/nixpkgs/pull/311292.
