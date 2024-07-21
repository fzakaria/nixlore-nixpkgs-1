From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: unbreak package by fixing imports for new mtl
Date: Sun, 21 Jul 2024 19:58:16 +0000
Message-ID: <328896.rc1685803173@nixpkgs.nixlore.dev>
In-Reply-To: <328896.patch.b72155f0fa34@nixpkgs.nixlore.dev>
References: <328896@nixpkgs.nixlore.dev> <328896.patch.b72155f0fa34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328896#discussion_r1685803173
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -4803,7 +4803,6 @@ broken-packages:
>    - pure-priority-queue # failure in job https://hydra.nixos.org/build/233258014 at 2023-09-02
>    - purescript-ast # failure in job https://hydra.nixos.org/build/233204157 at 2023-09-02
>    - purescript-cst # failure in job https://hydra.nixos.org/build/233197178 at 2023-09-02
> -  - purescript # failure in job https://hydra.nixos.org/build/253692073 at 2024-03-31

We normally don’t regenerate hackage-packages.nix on stable, so this is kinda a no-op, but it’s probably good for consistency anyway.
