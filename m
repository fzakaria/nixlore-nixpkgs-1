From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: shell completions unavailable
Date: Thu, 06 Mar 2025 04:35:12 +0000
Message-ID: <385573.c2702780646@nixpkgs.nixlore.dev>
In-Reply-To: <385573@nixpkgs.nixlore.dev>
References: <385573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385573#issuecomment-2702780646
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik, [warp daemon should be enabled by default via `services.cloudflare-warp`](https://github.com/NixOS/nixpkgs/blob/bc9c870bc5d16516b402188e1c9aa98e639fe57c/nixos/modules/services/networking/cloudflare-warp.nix#L51). can the completion command be included in the service module instead?

ping @treyfortmuller, as [maintainer of the module](https://github.com/NixOS/nixpkgs/blob/bc9c870bc5d16516b402188e1c9aa98e639fe57c/nixos/modules/services/networking/cloudflare-warp.nix#L98)
