From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:49:07 +0000
Message-ID: <328519.rc1685024227@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1684981525@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1684981525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685024227
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    let
> +      goEncore = callPackage ./go.nix { };
> +    in
> +    ''
> +      mkdir -p $out/share/runtimes
> +      cp -r $src/runtimes/* $out/share/runtimes
> +
> +      ln -s ${goEncore}/bin/* $out/bin

Is not possible like that.

![image](https://github.com/user-attachments/assets/673854a4-b6b2-4bd0-94ad-da4ddccef53f)

![image](https://github.com/user-attachments/assets/79006a73-1200-46e0-b8f6-527dde7b317f)
