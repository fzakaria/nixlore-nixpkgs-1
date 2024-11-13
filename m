From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: disable some hanging Darwin Hydra builds
Date: Wed, 13 Nov 2024 17:35:05 +0000
Message-ID: <355159.c2474298909@nixpkgs.nixlore.dev>
In-Reply-To: <355159@nixpkgs.nixlore.dev>
References: <355159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355159#issuecomment-2474298909
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pair points about Bun. I checked the prebuilt binaries of the [latest release](https://github.com/oven-sh/bun/releases/tag/bun-v1.1.34), and they hang with Rosetta emulation the same way.

I opened an issue upstream: https://github.com/oven-sh/bun/issues/15139
