From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srgn: init at 0.10.2
Date: Mon, 18 Mar 2024 21:13:35 +0000
Message-ID: <293076.rc1529287051@nixpkgs.nixlore.dev>
In-Reply-To: <293076.rc1529248231@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev> <293076.rc1529248231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076#discussion_r1529287051
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-qUkuE0Tws7pl0Hd9Dsi6+V74ErCv+BwdvTdCbvAjgIc=";
> +  };
> +
> +  cargoHash = "sha256-B0epxhyPoImoclQRQHVgKPxnEdb8ER2mjJgse7FtgqU=";
> +
> +  meta = with lib; {
> +    description = "A code surgeon for precise text and code transplantation.";
> +    homepage = "https://github.com/NixOS/nixpkgs/issues/293066";

whoops, you are correct.  should be fixed now.
