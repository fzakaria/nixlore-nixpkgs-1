From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sfml: 2.5.1 -> 2.6.1; csfml: 2.5.2 -> 2.6.1
Date: Thu, 06 Jun 2024 14:08:00 +0000
Message-ID: <312161.rc1629624913@nixpkgs.nixlore.dev>
In-Reply-To: <312161.patch.aac0c39ad098@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev> <312161.patch.aac0c39ad098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161#discussion_r1629624913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
> @@ -1,28 +1,41 @@
> [...]
>    };
> +
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ sfml ];
>    cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
>  
> -  meta = with lib; {
> +  prePatch = ''

```suggestion
  postPatch = ''
```
