From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: add 1.31, 1.32, 1.33, drop 1.27, 1.28, 1.29, 1.30, set default 1.33
Date: Tue, 24 Jun 2025 15:21:25 +0000
Message-ID: <413580.rc2164311691@nixpkgs.nixlore.dev>
In-Reply-To: <413580.patch.1e2cd4132435@nixpkgs.nixlore.dev>
References: <413580@nixpkgs.nixlore.dev> <413580.patch.1e2cd4132435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413580#discussion_r2164311691
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16281,12 +16281,12 @@ with pkgs;
> [...]
> -    kops_1_28
>      kops_1_29
>      kops_1_30
> +    kops_1_31
> +    kops_1_32
>      ;
> -  kops = kops_1_29;
> +  kops = kops_1_32;

Please mention this in the 25.11 release notes, including any breaking changes.

Glancing at the following...

- https://kops.sigs.k8s.io/releases/1.30-notes/
- https://kops.sigs.k8s.io/releases/1.31-notes/
- https://kops.sigs.k8s.io/releases/1.32-notes/

... it looks like we should probably link/mention https://kops.sigs.k8s.io/tutorial/upgrading-kubernetes/, at least.
