From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Fri, 28 Jun 2024 17:57:56 +0000
Message-ID: <322773.rc1659127154@nixpkgs.nixlore.dev>
In-Reply-To: <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev> <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#discussion_r1659127154
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    asciidoc
> +  ];
> +
> +  postBuildHook = "a2x --doctype manpage --format manpage man/metadata.1.adoc";
> +  postInstallHook = ''

```suggestion
  postInstall = ''
```
