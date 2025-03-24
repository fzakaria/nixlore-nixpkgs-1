From: "ProggerX" <ProggerX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jnitrace: init at 3.3.1
Date: Mon, 24 Mar 2025 16:03:36 +0000
Message-ID: <392738.rc2010480602@nixpkgs.nixlore.dev>
In-Reply-To: <392738.patch.da3e442de894@nixpkgs.nixlore.dev>
References: <392738@nixpkgs.nixlore.dev> <392738.patch.da3e442de894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392738#discussion_r2010480602
X-GitHub-Login: ProggerX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnitrace/package.nix b/pkgs/by-name/jn/jnitrace/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hexdump
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "A Frida based tool that traces usage of the JNI API in Android apps";
> +    homepage = "https://github.com/chame1eon/jnitrace";
> +    maintainers = [ lib.maintainers.axelkar ];

It seems that your maintainer handle is "axka"
https://github.com/NixOS/nixpkgs/blob/97dc21f791250738292997703f42e8ff49363367/maintainers/maintainer-list.nix#L2502
