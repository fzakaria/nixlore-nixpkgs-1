From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 17 Nov 2024 01:37:06 +0000
Message-ID: <351647.c2480883749@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2480883749
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,
I tried to implement what you mentioned but I'm getting `error: infinite recursion encountered`. Can't quite figure out what I'm doing wrong. Here are all the relevant bits in my nix-config:
https://github.com/damiankorcz/nix-config/blob/d6e463705091b42909c5227a864a9b637b85d806/flake.nix#L33
https://github.com/damiankorcz/nix-config/blob/d6e463705091b42909c5227a864a9b637b85d806/flake.nix#L64
https://github.com/damiankorcz/nix-config/blob/d6e463705091b42909c5227a864a9b637b85d806/hosts/desktop/default.nix#L16
https://github.com/damiankorcz/nix-config/blob/main/common/software/xppen.nix
