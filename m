From: "eth3lbert" <eth3lbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: fix libMagickWand-7.Q16HDRI path on darwin
Date: Thu, 30 Nov 2023 08:13:05 +0000
Message-ID: <271137.c1833289564@nixpkgs.nixlore.dev>
In-Reply-To: <271137@nixpkgs.nixlore.dev>
References: <271137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271137#issuecomment-1833289564
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- lua51Packages.magick
- lua52Packages.magick
- lua53Packages.magick
- lua54Packages.magick

  2 packages built:

- luajitPackages.magick
- vimPlugins.image-nvim
