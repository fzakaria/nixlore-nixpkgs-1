From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 13:58:31 +0000
Message-ID: <303010.rc1701888688@nixpkgs.nixlore.dev>
In-Reply-To: <303010.rc1701432732@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.rc1701432732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1701888688
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libXxf86vm
> +  ] ++ (lib.optionals stdenv.isDarwin [ Carbon ]);
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://fyne.io";
> +    description = "A GUI library and tools for golang";

:+1:
