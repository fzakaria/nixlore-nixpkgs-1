From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 5.0.7 -> 5.0.10
Date: Tue, 09 Apr 2024 04:35:11 +0000
Message-ID: <302242.rc1556874231@nixpkgs.nixlore.dev>
In-Reply-To: <302242.rc1556105120@nixpkgs.nixlore.dev>
References: <302242@nixpkgs.nixlore.dev> <302242.rc1556105120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302242#discussion_r1556874231
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -13,13 +13,13 @@
> [...]
>      owner = "asus-linux";
>      repo = "asusctl";
>      rev = version;
> -    hash = "sha256-thTzNB6GmzHG0BaaacmmQogRrLK1udkTYifEivwDtjM=";
> +    hash = "sha256-H8x3nfOFRv9DkbDkFw+LO1tdHiVyU3SzetqED4twPSk=";
>    };
>  
>    cargoHash = "";

Looks like it was added by mistake. Please remove it.
