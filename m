From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Sun, 15 Dec 2024 19:34:58 +0000
Message-ID: <362197.rc1885824755@nixpkgs.nixlore.dev>
In-Reply-To: <362197.rc1885813096@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.rc1885813096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1885824755
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -37,6 +37,15 @@
>          '';
>        };
>  
> +      noNvidiaDriverAssertion = lib.mkOption {

I don’t have a very strong position on this. I think `noNvidiaDriverAssertion` is more explicit to what it does.  `useExternalNvidiaDriver` might signal that there’s some kind of logic to handle that case IMO.
