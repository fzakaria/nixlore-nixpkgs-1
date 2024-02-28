From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick, graphicsmagick: remove build coreutils from cross-compiled output
Date: Wed, 28 Feb 2024 10:54:54 +0000
Message-ID: <291942.c1968727988@nixpkgs.nixlore.dev>
In-Reply-To: <291942@nixpkgs.nixlore.dev>
References: <291942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291942#issuecomment-1968727988
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applied the `lib.getExe'` suggestion, retargeted to staging (seems > 500 packages depend on \*magick indirectly)
