From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: init at
Date: Thu, 03 Oct 2024 21:34:56 +0000
Message-ID: <345352.c2392379487@nixpkgs.nixlore.dev>
In-Reply-To: <345352@nixpkgs.nixlore.dev>
References: <345352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345352#issuecomment-2392379487
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this line https://github.com/NixOS/nixpkgs/blob/2e9680e9bcbb39405052365441f6b1677ec0b14a/nixos/modules/services/x11/desktop-managers/xfce.nix#L102 is now picking up the new `exo` package instead of `xfce.exo` 😅.
