From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiary: init at 0.1.0
Date: Wed, 02 Oct 2024 10:16:06 +0000
Message-ID: <345894.rc1784257564@nixpkgs.nixlore.dev>
In-Reply-To: <345894.patch.0a89d2432afe@nixpkgs.nixlore.dev>
References: <345894@nixpkgs.nixlore.dev> <345894.patch.0a89d2432afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345894#discussion_r1784257564
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdiary/package.nix b/pkgs/by-name/rd/rdiary/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoSha256 = "sha256-7pbBwyCvvZ+YVybKH8kGD2BId54q95iVMLOWu/K4rUU=";
> +
> +  meta = with lib; {
> +    description = "Very simple diary writer";
> +    homepage = "https://github.com/lonyelon/rdiary";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ lonyelon ];
> +    platforms = platforms.linux;

can this be omitted, in which case rust platforms are used ?
