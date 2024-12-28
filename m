From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sat, 28 Dec 2024 10:49:38 +0000
Message-ID: <368704.rc1898889176@nixpkgs.nixlore.dev>
In-Reply-To: <368704.rc1898792203@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev> <368704.rc1898792203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#discussion_r1898889176
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godini/package.nix b/pkgs/by-name/go/godini/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/bilbilak/godini/blob/main/CHANGELOG.md";
> +    description = "INI Configuration Management Tool";
> +    homepage = "https://github.com/bilbilak/godini";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "godini";
> +    maintainers = with lib.maintainers; [ _4r7if3x ];
> +    platforms = with lib.platforms; freebsd ++ linux ++ darwin ++ windows;

Oh, I didn't know `unix` here means Unix-like...
