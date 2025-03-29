From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp: 0.7.0 -> 0.7.1
Date: Sat, 29 Mar 2025 03:47:53 +0000
Message-ID: <394165.rc2019691832@nixpkgs.nixlore.dev>
In-Reply-To: <394165.patch.c83f2d45a35b@nixpkgs.nixlore.dev>
References: <394165@nixpkgs.nixlore.dev> <394165.patch.c83f2d45a35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394165#discussion_r2019691832
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
> @@ -12,28 +12,28 @@
> [...]
>    nativeBuildInputs = [
>      cmake
>      pkg-config
>      python3
> +    git
>    ];
>    buildInputs =
>      [

Please remove the darwin workaround below.
