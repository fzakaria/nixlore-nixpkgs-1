From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Sun, 24 Aug 2025 04:29:40 +0000
Message-ID: <421047.rc2296502688@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2288874714@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2288874714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2296502688
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };

See #436358, it was indeed very easy.
