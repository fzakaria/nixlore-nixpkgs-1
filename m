From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Sun, 29 Jun 2025 08:47:50 +0000
Message-ID: <396399.c3016427532@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-3016427532
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sg-qwt nevermind, I dont think that's it.  It should not wait from what I know now.  

A couple of them from your search mention it is specifically because of some container networking like [this](https://github.com/simonwjackson/mountainous/blob/6d420bd7c137e973380ba35f67e129dc3e3d1c2a/modules/nixos/networking/tailscale/default.nix#L321) .

Without seeing logs / systemd-analyze, I think these changing it to `exec` is just masking some other issue.
