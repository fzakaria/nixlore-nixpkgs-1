From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: add meta.mainProgram
Date: Wed, 24 Jan 2024 22:14:42 +0000
Message-ID: <283569.c1909002385@nixpkgs.nixlore.dev>
In-Reply-To: <283569@nixpkgs.nixlore.dev>
References: <283569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283569#issuecomment-1909002385
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the file is generated (look at the first line) so your change will disappear during the next generation. I think you want to modify pkgs/development/node-packages/overrides.nix instead

That makes more sense, I pushed a change to edit the overrides file instead.
