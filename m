From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds, ddnet: add buildClient feature flag
Date: Mon, 20 Nov 2023 17:47:03 +0000
Message-ID: <268658.rc1399546495@nixpkgs.nixlore.dev>
In-Reply-To: <268658.rc1398932092@nixpkgs.nixlore.dev>
References: <268658@nixpkgs.nixlore.dev> <268658.rc1398932092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268658#discussion_r1399546495
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37681,6 +37681,10 @@ with pkgs;
>    ddnet = callPackage ../games/ddnet {
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL Security;
>    };
> +  ddnet-server = callPackage ../games/ddnet {
> +    buildClient = false;
> +    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL Security;
> +  };

Done
