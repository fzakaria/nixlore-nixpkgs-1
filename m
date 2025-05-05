From: "bn-c" <bn-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Mon, 05 May 2025 07:35:56 +0000
Message-ID: <404270.c2850152237@nixpkgs.nixlore.dev>
In-Reply-To: <404270@nixpkgs.nixlore.dev>
References: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270#issuecomment-2850152237
X-GitHub-Login: bn-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoCrealloc 
Thank you for the questions! 

The issue for me is not about storing the secret differently, since you can use many tools to store it safely like sops (used by the cloudflared module maintainer). 

My issue, and I apologies for not stating it clearly, is that the current solution requires login step, generating the tunnel's UUID, referencing the tunnel's local json config file, and specifying tunnel ingress. That could achieved by just passing the token to the service and centralize manage on Cloudflare console.
