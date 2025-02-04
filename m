From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: 0.4.2 -> 0.5.0
Date: Tue, 04 Feb 2025 19:47:20 +0000
Message-ID: <378694.rc1941798325@nixpkgs.nixlore.dev>
In-Reply-To: <378694.patch.bd37a0f0bedb@nixpkgs.nixlore.dev>
References: <378694@nixpkgs.nixlore.dev> <378694.patch.bd37a0f0bedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378694#discussion_r1941798325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -29,16 +29,16 @@ in
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "rust-hypervisor-firmware";
> -  version = "0.4.2";
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "cloud-hypervisor";
>      repo = pname;

```suggestion
    repo = "rust-hypervisor-firmware";
```
