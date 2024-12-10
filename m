From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: allow settting goModulesDrv
Date: Tue, 10 Dec 2024 11:05:51 +0000
Message-ID: <363617.c2531255818@nixpkgs.nixlore.dev>
In-Reply-To: <363617@nixpkgs.nixlore.dev>
References: <363617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363617#issuecomment-2531255818
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding such a use case, how about overriding `goModules` (and perhaps `vendorHash` and related attributes) with `overrideAttrs`?

Hm, I played some more with it and I think you're right and overrideAttrs is just enought, thanks!
