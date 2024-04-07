From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add noCentralLog option
Date: Sun, 07 Apr 2024 11:59:30 +0000
Message-ID: <291548.c2041445910@nixpkgs.nixlore.dev>
In-Reply-To: <291548@nixpkgs.nixlore.dev>
References: <291548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291548#issuecomment-2041445910
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add that `extraUpFlags` are only taken into account [when using](https://github.com/NixOS/nixpkgs/blob/72da83d9515b43550436891f538ff41d68eecc7f/nixos/modules/services/networking/tailscale.nix#L102) `authKeyFile`. Therefore it is not a solution for all of us.

Of cause the new `services.tailscale.extraDaemonFlags = [ "--no-logs-no-support" ];` will work!
