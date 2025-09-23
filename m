From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 23 Sep 2025 23:26:06 +0000
Message-ID: <409010.rc2373668462@nixpkgs.nixlore.dev>
In-Reply-To: <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev> <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#discussion_r2373668462
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -620,6 +620,8 @@ with pkgs;
>  
>    fetchNextcloudApp = callPackage ../build-support/fetchnextcloudapp { };
>  
> +  mirrors = config.mirrors;
> +

There shouldn't be a need to expose this as a top-level attribute.

```suggestion
```
