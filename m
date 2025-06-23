From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 21.0.0 -> 21.1.0
Date: Mon, 23 Jun 2025 23:12:13 +0000
Message-ID: <419405.rc2162670090@nixpkgs.nixlore.dev>
In-Reply-To: <419405.patch.34519077d014@nixpkgs.nixlore.dev>
References: <419405@nixpkgs.nixlore.dev> <419405.patch.34519077d014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419405#discussion_r2162670090
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
> @@ -13,7 +13,7 @@
>  
>  buildGoModule rec {
>    pname = "git-town";
> -  version = "21.0.0";
> +  version = "21.1.0";
>  
>    src = fetchFromGitHub {

The `version` gets propagated into the source definition automatically, but you will have to update the `hash` manually, otherwise the file will not get downloaded and the old one is reused instead.
