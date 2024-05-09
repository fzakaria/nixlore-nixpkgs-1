From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.2 -> 4.9.4
Date: Thu, 09 May 2024 22:32:16 +0000
Message-ID: <310409.rc1596059370@nixpkgs.nixlore.dev>
In-Reply-To: <310409.patch.49d656d258d1@nixpkgs.nixlore.dev>
References: <310409@nixpkgs.nixlore.dev> <310409.patch.49d656d258d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310409#discussion_r1596059370
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -90,9 +90,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
> +    description = "Quickly create and run optimised Windows, macOS and Linux virtual machines";
>      homepage = "https://github.com/quickemu-project/quickemu";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fedx-sudo ];
> +    maintainers = with maintainers; [ fedx-sudo flexiondotorg ];

```suggestion
    maintainers = with lib.maintainers; [ fedx-sudo flexiondotorg ];
```
