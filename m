From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pimsync: 0.3.0 -> 0.4.1
Date: Sun, 23 Mar 2025 14:25:15 +0000
Message-ID: <392402.rc2009131330@nixpkgs.nixlore.dev>
In-Reply-To: <392402.patch.085a38324179@nixpkgs.nixlore.dev>
References: <392402@nixpkgs.nixlore.dev> <392402.patch.085a38324179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392402#discussion_r2009131330
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
> @@ -12,17 +12,17 @@
> [...]
> +    hash = "sha256-EHDGiyDGNr6cPj2N2cTV0f7I9vmM/WIZTsPR1f+HFIE=";
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-QRbjv8k7JEktHjfwJGwVReu9lynB817edsyClOoAwoA=";
> +  cargoHash = "sha256-/6YjyKB/xOCTNZlKewddEaZ1ZN2PC5dQoP0A5If67MA=";
>  
>    PIMSYNC_VERSION = version;

this should be finalAttrs.version or somewhat. Is that even mandatory ?
