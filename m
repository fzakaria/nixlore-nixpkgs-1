From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: 2.3.11 -> 2.4.0
Date: Mon, 28 Apr 2025 05:23:50 +0000
Message-ID: <401944.rc2062906691@nixpkgs.nixlore.dev>
In-Reply-To: <401944.patch.81fb274f29b6@nixpkgs.nixlore.dev>
References: <401944@nixpkgs.nixlore.dev> <401944.patch.81fb274f29b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401944#discussion_r2062906691
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14414,9 +14414,7 @@ with pkgs;
>      jdk = jdk.override { enableJavaFX = true; };
>    };
>  
> -  gkrellm = callPackage ../applications/misc/gkrellm {
> -    inherit (darwin.apple_sdk.frameworks) IOKit;
> -  };
> +  gkrellm = callPackage ../applications/misc/gkrellm { };

Perhaps you could take this opportunity to move it to `pkgs/by-name` ?
