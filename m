From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: add meta.mainProgram
Date: Wed, 24 Jan 2024 19:59:15 +0000
Message-ID: <283569.c1908825136@nixpkgs.nixlore.dev>
In-Reply-To: <283569@nixpkgs.nixlore.dev>
References: <283569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283569#issuecomment-1908825136
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the file is generated (look at the first line) so your change will disappear during the next generation. 
I think you want to modify pkgs/development/node-packages/overrides.nix instead
