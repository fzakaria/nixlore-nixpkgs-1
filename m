From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bear: 3.1.3 -> 3.1.5
Date: Fri, 18 Oct 2024 18:09:27 +0000
Message-ID: <349267.rc1806854815@nixpkgs.nixlore.dev>
In-Reply-To: <349267.patch.7281ff8a09af@nixpkgs.nixlore.dev>
References: <349267@nixpkgs.nixlore.dev> <349267.patch.7281ff8a09af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349267#discussion_r1806854815
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -20,54 +20,81 @@
> [...]
> +  version = "3.1.5";
>  
>    src = fetchFromGitHub {
>      owner = "rizsotto";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-1nZPzgLWcmaRkOUXdm16IW2Nw/p1w8GBGEfZX/v+En0=";
> +    repo = "bear";

Why not set `repo` to `finalAttrs.pname`? Is there a convention I'm unaware of?
