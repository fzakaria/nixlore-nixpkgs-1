From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 15:45:38 +0000
Message-ID: <296350.rc1550004233@nixpkgs.nixlore.dev>
In-Reply-To: <296350@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550004233
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19173,6 +19173,10 @@ with pkgs;
>  
>    ko = callPackage ../development/tools/ko { };
>  
> +  komac = callPackage ../by-name/ko/komac/package.nix {
> +    inherit (darwin.apple_sdk_11_0.frameworks) SystemConfiguration;

This is not needed, just using `darwin` would be okay
