From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] immich: 1.119.0 -> 1.119.1
Date: Wed, 30 Oct 2024 10:57:49 +0000
Message-ID: <352155.rc1822371054@nixpkgs.nixlore.dev>
In-Reply-To: <352155.rc1821711364@nixpkgs.nixlore.dev>
References: <352155@nixpkgs.nixlore.dev> <352155.rc1821711364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352155#discussion_r1822371054
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -110,6 +111,37 @@ in
>        description = "The group immich should run as.";
>      };
>  
> +    settings = mkOption {
> +      default = null;

Do you want to force everyone to make a choice here or have it declarative-by-default?
