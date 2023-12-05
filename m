From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Tue, 05 Dec 2023 09:57:58 +0000
Message-ID: <271496.rc1415270342@nixpkgs.nixlore.dev>
In-Reply-To: <271496.r1764600582@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.r1764600582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1415270342
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20162,6 +20162,8 @@ with pkgs;
>  
>    surge-cli = callPackage ../development/tools/surge-cli { };
>  
> +  surrealist = callPackage ../development/tools/surrealist { };

move the default.nix file to pkgs/by-name/su/surrealist/package.nix
