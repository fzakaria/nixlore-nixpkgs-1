From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 07:30:24 +0000
Message-ID: <302488.rc1555347712@nixpkgs.nixlore.dev>
In-Reply-To: <302488@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555347712
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ldflags = [
> +    "-X=kcl-lang.io/cli/pkg/version.version=${version}"
> +  ];
> +
> +  subPackages = [ "cmd/kcl" ];
> +
> +  meta = with lib; {
> +    description = "The KCL Command Line Interface (CLI)";

```suggestion
    description = "A command line interface for KCL programming language";
```

This is excerpted from the repo description, but this description is not good enough, it almost duplicates the name of the package.
