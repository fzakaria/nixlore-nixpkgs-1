From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:05:31 +0000
Message-ID: <403246.rc2070016941@nixpkgs.nixlore.dev>
In-Reply-To: <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev> <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070016941
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12176,6 +12176,8 @@ with pkgs;
>  
>    rust-hypervisor-firmware = callPackage ../applications/virtualization/rust-hypervisor-firmware { };
>  
> +  rustHelloWorld = callPackage ../tools/misc/rust-hello-world { };
> +

new packages belong in `pkgs/by-name`
