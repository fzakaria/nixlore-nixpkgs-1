From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemarked-ng: remove
Date: Mon, 30 Dec 2024 09:33:00 +0000
Message-ID: <368706.rc1899412889@nixpkgs.nixlore.dev>
In-Reply-To: <368706.patch.8f96c5ad727a@nixpkgs.nixlore.dev>
References: <368706@nixpkgs.nixlore.dev> <368706.patch.8f96c5ad727a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368706#discussion_r1899412889
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -254,6 +254,7 @@ mapAliases {
>    cudaPackages_10_2 = throw "CUDA 10.2 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
>    cudaPackages_10 = throw "CUDA 10 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
>    cups-kyodialog3 = cups-kyodialog; # Added 2022-11-12
> +  cutemarked-ng = throw "'cutemarked-ng' has been removed due to lack of maintenance upstream."; # Added 2024-12-27

```suggestion
  cutemarked-ng = throw "'cutemarked-ng' has been removed due to lack of maintenance upstream. Consider using 'kdePackages.ghostwriter' instead"; # Added 2024-12-27
```
