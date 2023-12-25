From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Mon, 25 Dec 2023 21:20:36 +0000
Message-ID: <276453.rc1436154755@nixpkgs.nixlore.dev>
In-Reply-To: <276453.r1795953440@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.r1795953440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1436154755
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  LIBPCAP_LIBDIR = lib.makeLibraryPath [ libpcap ];
> +  LIBPCAP_VER = libpcap.version;
> +
> +  cargoSha256 = "5vbv4w17DdaTKuF3vQOfv74I8hp2Zpsp40ZlF08qWlc=";
> +
> +  meta = with lib; {
> +    description = "Network Top -- Help you monitor network traffic with bpf";

Maybe something like this for the short description. I suggest the change because the package name should not be included here (:
```suggestion
    description = "Network monitor network traffic using bpf";
```
