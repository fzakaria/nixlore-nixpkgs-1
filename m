From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-ld-rs: init at 2024-03-23
Date: Mon, 25 Mar 2024 09:58:34 +0000
Message-ID: <298607.c2017623556@nixpkgs.nixlore.dev>
In-Reply-To: <298607@nixpkgs.nixlore.dev>
References: <298607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298607#issuecomment-2017623556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this would be a good point to also rework baseLibraries, so that any addition to it does not overwrite all default entries. https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/programs/nix-ld.nix#L19C3-L19C17
