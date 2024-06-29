From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: unstable-2023-09-20 -> unstable-2024-06-28
Date: Sat, 29 Jun 2024 11:54:42 +0000
Message-ID: <323333.rc1659786251@nixpkgs.nixlore.dev>
In-Reply-To: <323333.patch.423ffc00cba5@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev> <323333.patch.423ffc00cba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333#discussion_r1659786251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jschon/default.nix b/pkgs/development/python-modules/jschon/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  pythonImportsCheck = [ "jschon" ];
> +
> +  meta = with lib; {
> +    description = "Object-oriented JSON Schema implementation for Python";
> +    homepage = "https://github.com/marksparkza/jschon";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

please set a maintainer
