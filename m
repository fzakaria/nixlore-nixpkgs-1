From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] centrifugo: 5.4.9 -> 6.1.0
Date: Tue, 08 Apr 2025 08:15:33 +0000
Message-ID: <396824.rc2032652812@nixpkgs.nixlore.dev>
In-Reply-To: <396824.rc2032596652@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev> <396824.rc2032596652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824#discussion_r2032652812
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
> @@ -16,23 +16,23 @@ let
> [...]
>      "-s"
>      "-w"
> -    "-X=github.com/centrifugal/centrifugo/v5/internal/build.Version=${version}"
> -    "-X=github.com/centrifugal/centrifugo/v5/internal/build.UsageStatsEndpoint=${statsEndpoint}"
> -    "-X=github.com/centrifugal/centrifugo/v5/internal/build.UsageStatsToken=${statsToken}"
> +    "-X github.com/centrifugal/centrifugo/v6/internal/build.Version=${version}"
> +    "-X github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsEndpoint=${statsEndpoint}"
> +    "-X github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsToken=${statsToken}"

will do, thanks for the hint. I had noticed that upstream did it differently and adapted from there :+1:
