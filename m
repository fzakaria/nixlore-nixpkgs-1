From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.maturinBuildHook: specify the output directory
Date: Mon, 18 Mar 2024 14:29:34 +0000
Message-ID: <291025.c2004072486@nixpkgs.nixlore.dev>
In-Reply-To: <291025@nixpkgs.nixlore.dev>
References: <291025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291025#issuecomment-2004072486
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `buildAntTestSubdir` since the documentation says to set it when using the cargo workspace.
I'm not familiar with rust packaging, but if it doesn't break other packages that use `maturinBuildHook`, the change looks good.
