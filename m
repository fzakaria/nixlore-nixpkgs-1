From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Sat, 03 Aug 2024 14:36:24 +0000
Message-ID: <303010.rc1702794365@nixpkgs.nixlore.dev>
In-Reply-To: <303010.rc1702101590@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.rc1702101590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1702794365
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      ]
> +    ));
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://fyne.io";
> +    description = "GUI library and tools for golang";

Makes sense to use their own description
