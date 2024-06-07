From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Fri, 07 Jun 2024 05:42:16 +0000
Message-ID: <316080.rc1630673544@nixpkgs.nixlore.dev>
In-Reply-To: <316080@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1630673544
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5214,7 +5214,7 @@ with pkgs;
>    firestarter = callPackage ../applications/misc/firestarter { };
>  
>    fits-cloudctl = callPackage ../tools/admin/fits-cloudctl { };
> -
> +

This change triggers the failure in the .editorconfig check as it introduces a trailing whitespace.
