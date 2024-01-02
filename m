From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat-cli: init at 1.1.0
Date: Tue, 02 Jan 2024 20:14:04 +0000
Message-ID: <275801.rc1439784062@nixpkgs.nixlore.dev>
In-Reply-To: <275801.patch.f45ee9917f0a@nixpkgs.nixlore.dev>
References: <275801@nixpkgs.nixlore.dev> <275801.patch.f45ee9917f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275801#discussion_r1439784062
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-0rOGZEMSPIU3gK31X8uozhMh/82HGbcCpGOGKZ0qvrc=";
> +  };
> +
> +  vendorHash = "sha256-DtEXgGYSkWO876so6LEOkhVwDt/zrflDZdY4O2lz1mw=";
> +
> +  patches = [
> +    ./mock-fix.patch
> +  ];

Maybe I'm missing something, but the patch doesn't seem to do anything because `doCheck = false;` is set? I removed both the patch and these lines, and it builds and runs. Else it LGTM.
