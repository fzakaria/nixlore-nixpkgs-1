From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix darwin build
Date: Fri, 07 Mar 2025 20:08:58 +0000
Message-ID: <387998.r2668220210@nixpkgs.nixlore.dev>
In-Reply-To: <387998@nixpkgs.nixlore.dev>
References: <387998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387998#pullrequestreview-2668220210
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks
Small changes suggested but don't prevent verifying the fixes work on darwin

cc: @n8henrie
`nixpkgs-review pr 387998 --show-result` would be ideal
Or if you have flakes enabled `nix build github:philiptaron/nixpkgs/tailscale-darwin-test-fix#tailscale` would be helpful. Thanks
