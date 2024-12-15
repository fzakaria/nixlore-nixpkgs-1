From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Sun, 15 Dec 2024 19:08:21 +0000
Message-ID: <362197.rc1885813096@nixpkgs.nixlore.dev>
In-Reply-To: <362197.patch.6f481dc218ff@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.patch.6f481dc218ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1885813096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -37,6 +37,15 @@
>          '';
>        };
>  
> +      noNvidiaDriverAssertion = lib.mkOption {

Maybe something more specific like `useExternalNvidiaDriver` or so?
