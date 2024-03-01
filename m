From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add option to pass flags to tailscaled
Date: Fri, 01 Mar 2024 10:25:13 +0000
Message-ID: <291907.c1972924777@nixpkgs.nixlore.dev>
In-Reply-To: <291907@nixpkgs.nixlore.dev>
References: <291907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291907#issuecomment-1972924777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't everything you'd want to pass to the daemon also persisted when you pass it to the up command as a setting?

Not everything, things like ``--socks5-server`` can't be passed via tailscale up.
