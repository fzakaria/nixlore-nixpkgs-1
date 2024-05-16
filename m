From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 07:40:24 +0000
Message-ID: <311299.rc1602779491@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600574997@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600574997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1602779491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
>  
>    };
>  
> +  # Format for defining configuration of some PHP services, that use "include 'config.php';" approach.
> +  php = {finalVariable ? null}: with lib; let

Well, lot of small changes does add up too. But I do not feel strongly about this.
