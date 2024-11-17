From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phylophlan: init at 3.1.1
Date: Sun, 17 Nov 2024 22:12:01 +0000
Message-ID: <356788.rc1845672000@nixpkgs.nixlore.dev>
In-Reply-To: <356788.patch.d7c2ac6b16e0@nixpkgs.nixlore.dev>
References: <356788@nixpkgs.nixlore.dev> <356788.patch.d7c2ac6b16e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356788#discussion_r1845672000
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phylophlan/package.nix b/pkgs/by-name/ph/phylophlan/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pname = "phylophlan";
> +    version = "3.1.1";
> +    pyproject = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "biobakery";
> +      repo = "phylophlan";
> +      rev = finalAttrs.version;

`rev = "refs/tags/${finalAttrs.version}"` would be safer in case there is ever a branch matching the tag name
