From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 08:38:59 +0000
Message-ID: <283768.rc1467358577@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467358577
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker/package.nix b/pkgs/by-name/ne/netmaker/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --zsh <($out/bin/nmctl completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "WireGuard automation from homelab to enterprise - Community Edition";
> +    homepage = "https://netmaker.io";
> +    changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
> +    license = lib.licenses.asl20;

Pro version of netmaker is licensed under `The Netmaker Enterprise license` not `Apache-2.0`
