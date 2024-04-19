From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogedns: init at 0.2.6
Date: Fri, 19 Apr 2024 10:31:37 +0000
Message-ID: <305139.rc1572170868@nixpkgs.nixlore.dev>
In-Reply-To: <305139@nixpkgs.nixlore.dev>
References: <305139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305139#discussion_r1572170868
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7495,6 +7495,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  dogedns = callPackage ../by-name/do/dogedns/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Security;

Maybe just add `darwin` to package input?
