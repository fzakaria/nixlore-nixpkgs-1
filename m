From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Mon, 24 Jun 2024 10:08:43 +0000
Message-ID: <317333.c2186178426@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2186178426
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fidgetingbits about buildNpmPackage, you could ask on https://matrix.to/#/#nodejs:nixos.org or open an issue.

As for the neovim wrapper, it looks ok. Usually when a package is renamed or removed, an alias is created to hint at the new package. I dont see this in this PR so it would be a welcome addition.
