From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/xdg/*: disable by default
Date: Tue, 16 Jul 2024 17:58:36 +0000
Message-ID: <327703.c2231499157@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703#issuecomment-2231499157
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this already addressed with the minimal profile?
https://github.com/NixOS/nixpkgs/blob/d9a71b5511a54ebdabdfec841b310c1102d83e30/nixos/modules/profiles/minimal.nix#L39

Also if this PR merges, we need to check all the wayland compositors.
