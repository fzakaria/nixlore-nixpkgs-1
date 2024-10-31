From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unclog: init at 0.7.3
Date: Thu, 31 Oct 2024 10:34:32 +0000
Message-ID: <349227.rc1824233490@nixpkgs.nixlore.dev>
In-Reply-To: <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
References: <349227@nixpkgs.nixlore.dev> <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349227#discussion_r1824233490
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unclog/package.nix b/pkgs/by-name/un/unclog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      unclog allows you to build your changelog from a collection of independent
> +      files. This helps prevent annoying and unnecessary merge conflicts when
> +      collaborating on shared codebases.
> +    '';
> +    homepage = "https://github.com/informalsystems/unclog";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ johnletey ];

missing `mainProgram`
