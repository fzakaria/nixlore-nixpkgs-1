From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Mon, 29 Dec 2025 22:54:39 +0000
Message-ID: <363887.c3697712563@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-3697712563
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously due to the PR mentioned above. And linux 6.16 onwards doesn't need the param.

https://github.com/NixOS/nixpkgs/blob/756ec7fea86ee672a5bb2a6f223820b0ecfacf38/nixos/modules/virtualisation/virtualbox-host.nix#L167-L177
