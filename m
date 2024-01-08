From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.image-nvim: correct magick dependency
Date: Mon, 08 Jan 2024 09:40:37 +0000
Message-ID: <279564.c1880661122@nixpkgs.nixlore.dev>
In-Reply-To: <279564@nixpkgs.nixlore.dev>
References: <279564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279564#issuecomment-1880661122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin is not able to find `magick`. Isn't adding `luajitPackages.magick` to `propagatedBuildInputs` equivalent to the [former patch](https://github.com/NixOS/nixpkgs/commit/bb72dfdb81dbcd338658a11c2e46e357b8b221a6#diff-e1bfc414d9d79936eebca7cb6816909ad989b6a388efa69af4e26bac14b5e23d) ?
