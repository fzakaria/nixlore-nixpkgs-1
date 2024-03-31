From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Sun, 31 Mar 2024 16:16:53 +0000
Message-ID: <300343.rc1545728488@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1545728488
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -1,22 +1,24 @@
> [...]
>  , nixosTests
>  , ...
>  }:
> -
>  beamPackages.mixRelease rec {
> -  pname = "pleroma";
> -  version = "3.11.0";
> +  pname = "akkoma";

I'm not sure why the pname was pleroma up until now, but I'm unsure if changing it would have unintended side effects.
