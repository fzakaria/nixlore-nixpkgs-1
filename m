From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Sat, 30 Dec 2023 20:05:11 +0000
Message-ID: <276453.rc1438701602@nixpkgs.nixlore.dev>
In-Reply-To: <276453.rc1436154755@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.rc1436154755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1438701602
X-GitHub-Login: marcusramberg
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

Thanks for your review. I've addressed your other points, but I don't understand this one. Network top is not the name of the program, netop is. :) This description was taken from the upstream github repo.
