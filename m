From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 4.4.4 -> 5.0.2
Date: Fri, 17 Jan 2025 18:25:12 +0000
Message-ID: <374168.rc1920588034@nixpkgs.nixlore.dev>
In-Reply-To: <374168.rc1920489999@nixpkgs.nixlore.dev>
References: <374168@nixpkgs.nixlore.dev> <374168.rc1920489999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374168#discussion_r1920588034
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -7,16 +7,16 @@
> [...]
>    pname = "davis";
> -  version = "4.4.4";
> +  version = "5.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "tchapi";
>      repo = "davis";
>      rev = "v${finalAttrs.version}";

Fixed in 80a399b.
