From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 08 Jul 2025 14:51:16 +0000
Message-ID: <421352.c3049275268@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#issuecomment-3049275268
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to configure alejandra to format like nix fmt in vscode?

yes, change your formatter in VScode to `nixfmt` :sunglasses: 
on a more serious note, additionally run `nix fmt` or `nix-shell --run treefmt` before committing
