From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Mon, 05 May 2025 06:33:15 +0000
Message-ID: <404270.c2850035427@nixpkgs.nixlore.dev>
In-Reply-To: <404270@nixpkgs.nixlore.dev>
References: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270#issuecomment-2850035427
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I dont really understand the need for a new module here. It looks like the cloudflared module already has the functionality you are looking for? So your only issue is that you have to use a credential file instead of specifying the token directly in your nix config?
You should not specify a secret in a Nix config directly anyway for production use, as that secret will end up in the (world-readable) Nix store.
