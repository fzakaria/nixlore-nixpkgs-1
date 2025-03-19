From: "dandedotdev" <dandedotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yew-fmt: 0.5.5 -> 0.6
Date: Wed, 19 Mar 2025 02:51:06 +0000
Message-ID: <390947.rc2002323238@nixpkgs.nixlore.dev>
In-Reply-To: <390947.rc2001535252@nixpkgs.nixlore.dev>
References: <390947@nixpkgs.nixlore.dev> <390947.rc2001535252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390947#discussion_r2002323238
X-GitHub-Login: dandedotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -2,22 +2,26 @@
> [...]
>    pname = "yew-fmt";
> -  version = "0.5.5";
> +  version = "0.6";
>  
>    src = fetchFromGitHub {
>      owner = "its-the-shrimp";
> -    repo = "yew-fmt";
> +    repo = pname;

I read the `package.nix` of other packages and found this kind of pattern, thank you for pointing out the fact that I should revert it.
