From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 22:20:58 +0000
Message-ID: <270727.rc1408489182@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408416741@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408416741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408489182
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
> @@ -0,0 +1,27 @@
> +{ lib, ... }:
> +
> +{
> +
> +  # Disable switching to a new configuration. This is not a necessary

Maybe we can rename the profile to `appliance` or something to stress this more?
