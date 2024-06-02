From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eta: init at 1.0.1
Date: Sun, 02 Jun 2024 11:58:08 +0000
Message-ID: <316022.rc1623394906@nixpkgs.nixlore.dev>
In-Reply-To: <316022.rc1623393269@nixpkgs.nixlore.dev>
References: <316022@nixpkgs.nixlore.dev> <316022.rc1623393269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316022#discussion_r1623394906
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eta/package.nix b/pkgs/by-name/et/eta/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "man"
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"

No, it failed without it
