From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:13:04 +0000
Message-ID: <346043.rc1786930876@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786281585@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786281585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786930876
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18810,14 +18810,22 @@ with pkgs;
>  
>    xcode-install = callPackage ../development/tools/xcode-install { };
>  
> -  xcodebuild = callPackage ../development/tools/xcbuild/wrapper.nix {
> +  xcbuild = callPackage ../by-name/xc/xcbuild/wrapper.nix {

I’ll rename `wrapper.nix` to `package.nix` in the other PR, which passes `nixpkgs-vet`. I also formatted it in a followup commit.
