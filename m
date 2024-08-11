From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.8.0 -> 1.0.0
Date: Sun, 11 Aug 2024 13:08:19 +0000
Message-ID: <333897.rc1712983917@nixpkgs.nixlore.dev>
In-Reply-To: <333897.rc1712980121@nixpkgs.nixlore.dev>
References: <333897@nixpkgs.nixlore.dev> <333897.rc1712980121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333897#discussion_r1712983917
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
> @@ -11,27 +13,29 @@
> [...]
>    pname = "harmonia";
> -  version = "0.8.0";
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = pname;
>      rev = "refs/tags/${pname}-v${version}";

Does this belong in the same update commit, or a separate one?
