From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat-cli: init at 1.1.0
Date: Tue, 26 Dec 2023 20:09:42 +0000
Message-ID: <275801.rc1436598249@nixpkgs.nixlore.dev>
In-Reply-To: <275801.patch.f45ee9917f0a@nixpkgs.nixlore.dev>
References: <275801@nixpkgs.nixlore.dev> <275801.patch.f45ee9917f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275801#discussion_r1436598249
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ./mock-fix.patch
> +  ];
> +
> +  # Checks currently fail because of an issue with github.com/studio-b12/goat/mocks
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An integration testing tool for HTTP APIs uisng a simple script language.";

The dot at the end should be removed (:
```suggestion
    description = "An integration testing tool for HTTP APIs uisng a simple script language";
```
