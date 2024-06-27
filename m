From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 550.54.14 -> 555.58
Date: Thu, 27 Jun 2024 19:35:14 +0000
Message-ID: <322963.c2195526276@nixpkgs.nixlore.dev>
In-Reply-To: <322963@nixpkgs.nixlore.dev>
References: <322963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322963#issuecomment-2195526276
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Source of ollama https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ol/ollama/package.nix

`nvidia_x11` should already be linked into `/run/opengl-driver/lib`, the explicit reference is redundant, and wrong.
