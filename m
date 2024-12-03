From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glob expressions broken in `hardware.deviceTree.overlays.*.filter`
Date: Tue, 03 Dec 2024 06:02:17 +0000
Message-ID: <361326.c2513635651@nixpkgs.nixlore.dev>
In-Reply-To: <361326@nixpkgs.nixlore.dev>
References: <361326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361326#issuecomment-2513635651
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the actual use case here?

Not breaking backwards compatibility as defined here: https://search.nixos.org/options?channel=24.11&show=hardware.deviceTree.overlays.*.filter&from=0&size=50&sort=relevance&type=packages&query=deviceTree+filter

The option says it uses a glob expression and shows one in the example usage.
