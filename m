From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueransim: init at 3.2.6-unstable-2024-08-27
Date: Fri, 03 Jan 2025 20:32:23 +0000
Message-ID: <360619.rc1902141650@nixpkgs.nixlore.dev>
In-Reply-To: <360619.patch.b3204d9a9daa@nixpkgs.nixlore.dev>
References: <360619@nixpkgs.nixlore.dev> <360619.patch.b3204d9a9daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360619#discussion_r1902141650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    lksctp-tools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    iproute2

Can we wrap instead? Otherwise we polite peer dependencies unnecessarily
