From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reformat Nixpkgs
Date: Sun, 17 Nov 2024 18:50:55 +0000
Message-ID: <322520.c2481425864@nixpkgs.nixlore.dev>
In-Reply-To: <322520@nixpkgs.nixlore.dev>
References: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2481425864
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we include `formatter = forAllSystems (system: self.legacyPackages.${system}.nixfmt-rfc-style);` in flake.nix?
