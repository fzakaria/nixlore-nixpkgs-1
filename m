From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Mon, 12 Aug 2024 20:19:49 +0000
Message-ID: <332183.rc1714322593@nixpkgs.nixlore.dev>
In-Reply-To: <332183.rc1712956249@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.rc1712956249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1714322593
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/containerd-config.nix b/nixos/tests/k3s/containerd-config.nix
> @@ -0,0 +1,58 @@
> [...]
> +            "--disable coredns"
> +            "--disable local-storage"
> +            "--disable metrics-server"
> +            "--disable servicelb"
> +            "--disable traefik"
> +            "--node-name ${nodeName}"
> +          ];
> +          gracefulNodeShutdown = {

@thomasjm Can you remove `gracefulNodeShutdown` section as requested?
