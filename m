From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: init at 0.7.0 take 2
Date: Fri, 01 Mar 2024 00:02:37 +0000
Message-ID: <291744.rc1508326620@nixpkgs.nixlore.dev>
In-Reply-To: <291744.rc1508255920@nixpkgs.nixlore.dev>
References: <291744@nixpkgs.nixlore.dev> <291744.rc1508255920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291744#discussion_r1508326620
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    gcc12
> +
> +  ] ++ lib.optional nvidia [
> +    addOpenGLRunpath
> +  ];
> +
> +  buildInputs = [ openssl ]
> +    ++ lib.optional nvidia cudatoolkit

I read through a bunch of the cuda project board and the roadmap that I understood looked like progress in this regard
