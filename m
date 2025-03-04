From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Tue, 04 Mar 2025 21:03:27 +0000
Message-ID: <387031.rc1980226598@nixpkgs.nixlore.dev>
In-Reply-To: <387031.rc1980213221@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev> <387031.rc1980213221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#discussion_r1980226598
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -63,14 +63,21 @@ let
> [...]
> +    version = "4.4-stable";
>  
>      src = fetchFromGitHub {
>        owner = "godotengine";
>        repo = "godot";
> -      rev = commitHash;
> -      hash = "sha256-v2lBD3GEL8CoIwBl3UoLam0dJxkLGX0oneH6DiWkEsM=";
> +      rev = version;

Done.  I guess the difference here is that `tag` will match the tag explicitly `refs/tags/${tag}` rather than possibly being ambiguous?
