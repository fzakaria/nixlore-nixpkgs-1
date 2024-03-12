From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validator-nu: 22.9.29 -> 23.4.11-unstable-2023-12-18
Date: Tue, 12 Mar 2024 06:41:24 +0000
Message-ID: <294774.rc1520928615@nixpkgs.nixlore.dev>
In-Reply-To: <294774.rc1518967462@nixpkgs.nixlore.dev>
References: <294774@nixpkgs.nixlore.dev> <294774.rc1518967462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294774#discussion_r1520928615
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -10,14 +10,14 @@
>  
>  let
>    pname = "validator-nu";
> -  version = "22.9.29";
> +  version = "2023-12-18";

Thanks, hopefully `23.4.11-unstable-2023-12-18` is OK now. I saw that `23.4.11` was the highest version tagged in the parent commits.
