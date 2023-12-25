From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Mon, 25 Dec 2023 21:17:08 +0000
Message-ID: <276453.rc1436154432@nixpkgs.nixlore.dev>
In-Reply-To: <276453.r1795953440@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.r1795953440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1436154432
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "5vbv4w17DdaTKuF3vQOfv74I8hp2Zpsp40ZlF08qWlc=";
> +
> +  meta = with lib; {
> +    description = "Network Top -- Help you monitor network traffic with bpf";
> +    homepage = "https://github.com/ZingerLittleBee/netop";
> +    changelog = "https://github.com/ZingerLittleBee/netop/raw/v${version}/CHANGELOG.md";
> +    platforms = platforms.linux;
> +    license = [ licenses.mit ];

When only having one license this is the preferred way of writing it.
```suggestion
    license = licenses.mit;
```
