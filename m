From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyterhub: Missing admin dashboard
Date: Tue, 29 Apr 2025 21:31:30 +0000
Message-ID: <402902.c2840297010@nixpkgs.nixlore.dev>
In-Reply-To: <402902@nixpkgs.nixlore.dev>
References: <402902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402902#issuecomment-2840297010
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an example of including the dashboard as an override, see [my jupyterhub config](https://git.cobalt.rocks/shared-configs/nixos-ng/-/blob/main/hosts/sulfur/jupyter-hub.nix?ref_type=heads#L8). It also includes a working build of the dashboard in [`pkgs/juyterhub-admin`](https://git.cobalt.rocks/shared-configs/nixos-ng/-/tree/main/pkgs/jupyterhub-admin?ref_type=heads)
