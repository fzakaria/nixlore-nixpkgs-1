From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qmk: ensure plugdev groups exists
Date: Fri, 08 Dec 2023 15:15:41 +0000
Message-ID: <272506.c1847355565@nixpkgs.nixlore.dev>
In-Reply-To: <272506@nixpkgs.nixlore.dev>
References: <272506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272506#issuecomment-1847355565
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users that need access to plugdev-grouped devices can modify their groups in their configuration. I think receiving an access denied error and the possibility to easily check file ownership is a good enough UX :)

If you think that this is not good enough, then we should create a separate issue and also apply any improvements to other places like https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/glasgow.nix and https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/hackrf.nix, which also just create the group.
