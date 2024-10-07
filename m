From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glom: fix build
Date: Mon, 07 Oct 2024 08:40:14 +0000
Message-ID: <346684.rc1789780962@nixpkgs.nixlore.dev>
In-Reply-To: <346684.patch.fb375fdea6ee@nixpkgs.nixlore.dev>
References: <346684@nixpkgs.nixlore.dev> <346684.patch.fb375fdea6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346684#discussion_r1789780962
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      --prefix PYTHONPATH : "${placeholder "out"}/${python311.sitePackages}"
> +      --set PYTHONHOME "${finalAttrs.python}"
> +    )
> +  '';
> +
> +  meta = {
> +    description = "Easy-to-use database designer and user interface";
> +    homepage = "http://www.glom.org/";

The homepage needs to be updated. It's redirecting to some obscure website.
