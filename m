From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Fri, 08 Mar 2024 20:45:54 +0000
Message-ID: <291516.rc1518274703@nixpkgs.nixlore.dev>
In-Reply-To: <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1518274703
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # Project has no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "CLI Ebook Reader";
> +    homepage = "https://github.com/wustho/epy";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ perstark ];

should have meta.mainProgram attribute
