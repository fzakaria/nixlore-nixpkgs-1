From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linalg: init at 2.2
Date: Wed, 16 Apr 2025 21:23:09 +0000
Message-ID: <399290.rc2047781225@nixpkgs.nixlore.dev>
In-Reply-To: <399290.patch.6c98eb583a81@nixpkgs.nixlore.dev>
References: <399290@nixpkgs.nixlore.dev> <399290.patch.6c98eb583a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399290#discussion_r2047781225
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linalg/package.nix b/pkgs/by-name/li/linalg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-2I+sJca0tf/CcuoqaldfwPVRrzNriTXO60oHxsFQSnE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp linalg.h $out/include/
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
