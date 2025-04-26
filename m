From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Sat, 26 Apr 2025 05:55:31 +0000
Message-ID: <396399.c2831883147@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-2831883147
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been working well for me ordering my tailscale bound services with `.after` and `.wants` `network-online.target`.
