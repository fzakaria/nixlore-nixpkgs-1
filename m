From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: unstable-2023-04-27 -> unstable-2023-11-10
Date: Sat, 25 Nov 2023 19:31:20 +0000
Message-ID: <269893.c1826404802@nixpkgs.nixlore.dev>
In-Reply-To: <269893@nixpkgs.nixlore.dev>
References: <269893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269893#issuecomment-1826404802
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed it by adding this to my packages: `inputs.pop-shell.legacyPackages.${system}.gnomeExtensions.pop-shell`, where the pop-shell input is "github:dawidd6/nixpkgs?branch=pop-shell-bump". I did relog, yes.
