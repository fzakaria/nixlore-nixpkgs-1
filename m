From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Sun, 26 May 2024 23:54:25 +0000
Message-ID: <314404.c2132438999@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2132438999
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, but I was looking for a way to stop it trying to use `aligned_alloc` as has been done in e.g. https://github.com/NixOS/nixpkgs/blob/a5f800ab48f10417fb626a07c67a10cb4fac33f6/pkgs/development/web/nodejs/nodejs.nix#L57
