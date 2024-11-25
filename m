From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol.*: 1.4.0 -> 1.4.4
Date: Mon, 25 Nov 2024 16:05:45 +0000
Message-ID: <358289.rc1856879592@nixpkgs.nixlore.dev>
In-Reply-To: <358289.patch.029b8c50ea3f@nixpkgs.nixlore.dev>
References: <358289@nixpkgs.nixlore.dev> <358289.patch.029b8c50ea3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358289#discussion_r1856879592
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
> @@ -1,36 +1,32 @@
> [...]
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "nvml-wrapper-0.10.0" = "sha256-pMiULWT+nJXcDfLDeACG/DaPF5+AbzpoIUWWWz8mQ+0=";
> -    };
> -  };
> +  useFetchCargoVendor = true;

cool 👍🏼
