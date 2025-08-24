From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Sun, 24 Aug 2025 04:01:07 +0000
Message-ID: <421047.rc2296496771@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2288874714@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2288874714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2296496771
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

I suppose I could just import that file, but import with callPackage passed down is just callPackage and doesn't seem like it's in the spirit of the check. :thinking: 

Is this a case where we can just move an entire package set to by-name? It doesn't look like a particularly complicated one to do...
