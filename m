From: "mattfield" <mattfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator: 0.19.0 -> 0.20.0
Date: Thu, 22 May 2025 08:48:41 +0000
Message-ID: <406486.c2900412601@nixpkgs.nixlore.dev>
In-Reply-To: <406486@nixpkgs.nixlore.dev>
References: <406486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406486#issuecomment-2900412601
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `buildGoModule` rather than `buildGo124Module` as `buildGoModule` is set to 1.24 in `master` anyway (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L9917)
