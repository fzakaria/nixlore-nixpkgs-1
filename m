From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 16:24:53 +0000
Message-ID: <362949.c2526206356@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526206356
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into the Plasma6 Module, it just seems to install kio explicitly. I'm not sure that's a good solution for the GNOME module and every WM module?

https://github.com/NixOS/nixpkgs/blob/4dc2fc4e62dbf62b84132fe526356fbac7b03541/nixos/modules/services/desktop-managers/plasma6.nix#L76
