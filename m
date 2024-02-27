From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Tue, 27 Feb 2024 21:10:58 +0000
Message-ID: <291892.rc1504996093@nixpkgs.nixlore.dev>
In-Reply-To: <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1504996093
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9860,6 +9860,8 @@ with pkgs;
>  
>    kyverno = callPackage ../applications/networking/cluster/kyverno { };
>  
> +  kyverno-chainsaw = callPackage ../application/networking/cluster/kyverno-chainsaw { };
> +

When placing the package under the `pkgs/by-name` tree (see above) the changes in `all-packages.nix` are no longer necessary
```suggestion
```
