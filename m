From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp_4: init at 4.0.2
Date: Fri, 24 Nov 2023 16:16:16 +0000
Message-ID: <269374.rc1404504813@nixpkgs.nixlore.dev>
In-Reply-To: <269374.patch.0fec8443d1ea@nixpkgs.nixlore.dev>
References: <269374@nixpkgs.nixlore.dev> <269374.patch.0fec8443d1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269374#discussion_r1404504813
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41298,6 +41298,8 @@ with pkgs;
>  
>    utf8cpp = callPackage ../development/libraries/utf8cpp { };
>  
> +  utf8cpp_4 = callPackage ../development/libraries/utf8cpp/4.nix { };
> +

```suggestion
```

New top-level packages should go to `pkgs/by-name`  https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
