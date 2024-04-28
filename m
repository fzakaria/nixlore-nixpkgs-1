From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mahotas: remove freeimage dependency
Date: Sun, 28 Apr 2024 22:21:54 +0000
Message-ID: <293621.c2081678584@nixpkgs.nixlore.dev>
In-Reply-To: <293621@nixpkgs.nixlore.dev>
References: <293621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293621#issuecomment-2081678584
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is removing the need for patching by completely removing the dependency. It's an optional feature and its use is now discouraged (except for backwards compatibility) as freeimage is no longer the best choice for loading a broad range of image formats
