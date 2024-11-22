From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:58:55 +0000
Message-ID: <352657.c2494696117@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494696117
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial password is only set when the server is first initialized. If you want it to be set, either delete your existing seafile data to cause a new setup, or run the management CLI manually like the module does:
https://github.com/NixOS/nixpkgs/blob/073099d0f7a1fe42490ba95f7295f78434004197/nixos/modules/services/networking/seafile.nix#L475
