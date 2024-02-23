From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codefresh: init at 0.87.3
Date: Fri, 23 Feb 2024 15:02:56 +0000
Message-ID: <290861.rc1500793991@nixpkgs.nixlore.dev>
In-Reply-To: <290861.r1898322950@nixpkgs.nixlore.dev>
References: <290861@nixpkgs.nixlore.dev> <290861.r1898322950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290861#discussion_r1500793991
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -519,6 +519,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security CoreServices;
>    };
>  
> +  codefresh = callPackage ../by-name/co/codefresh/package.nix { };
> +

```suggestion
```
