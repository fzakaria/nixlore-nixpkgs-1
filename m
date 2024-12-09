From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primitive: init at 0-unstable-2020-05-04
Date: Mon, 09 Dec 2024 19:50:07 +0000
Message-ID: <363381.rc1876641279@nixpkgs.nixlore.dev>
In-Reply-To: <363381.rc1875148122@nixpkgs.nixlore.dev>
References: <363381@nixpkgs.nixlore.dev> <363381.rc1875148122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363381#discussion_r1876641279
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primitive/package.nix b/pkgs/by-name/pr/primitive/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Reproducing images with geometric primitives";
> +    homepage = "https://github.com/fogleman/primitive";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

forgot to push this change.
