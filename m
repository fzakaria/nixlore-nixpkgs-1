From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 11:32:09 +0000
Message-ID: <351062.rc1818068047@nixpkgs.nixlore.dev>
In-Reply-To: <351062.patch.e2bcbb198417@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.patch.e2bcbb198417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1818068047
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -601,6 +601,8 @@ in {
>  
>      msi-ec = callPackage ../os-specific/linux/msi-ec { };
>  
> +    mem-encryption-tests = callPackage ../os-specific/linux/mem-encryption-tests { };

```suggestion
    tsme-test = callPackage ../os-specific/linux/test-tsme { };
```
Or `amd-tsme-test`? Just an idea.
