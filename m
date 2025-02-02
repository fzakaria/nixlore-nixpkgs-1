From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: 0.4.2 -> 0.5.0
Date: Sun, 02 Feb 2025 03:53:37 +0000
Message-ID: <378694.rc1938393898@nixpkgs.nixlore.dev>
In-Reply-To: <378694.patch.bd37a0f0bedb@nixpkgs.nixlore.dev>
References: <378694@nixpkgs.nixlore.dev> <378694.patch.bd37a0f0bedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378694#discussion_r1938393898
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -29,16 +29,16 @@ in
> [...]
>    pname = "rust-hypervisor-firmware";
> -  version = "0.4.2";
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "cloud-hypervisor";
>      repo = pname;
>      rev = version;

change to tag while you're at it
