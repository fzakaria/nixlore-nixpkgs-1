From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Wed, 27 Mar 2024 04:09:11 +0000
Message-ID: <299093.rc1540432921@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1540432921
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/vtimezone $out/bin
> +    ./vzic --output-dir $out/share/vtimezone
> +    mv vzic $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/libical/vzicr";

Typo in url
```suggestion
    homepage = "https://github.com/libical/vzic";
```
