From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Wed, 20 Mar 2024 22:15:35 +0000
Message-ID: <297045.rc1532953268@nixpkgs.nixlore.dev>
In-Reply-To: <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1532953268
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tproxy/package.nix b/pkgs/by-name/tp/tproxy/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kevwan";
> +    repo = "tproxy";
> +    rev = "v${version}";
> +    hash = "sha256-d4ZijF3clu00WZQGlurTkGkedurjt9fqfShdjbZWCSI=";
> +  };
> +
> +  vendorHash = "sha256-tnVzX0crDdkRND7Au0CaTdmwLVxVjxU1jxCRutl48S8=";

```suggestion
  vendorHash = "sha256-tnVzX0crDdkRND7Au0CaTdmwLVxVjxU1jxCRutl48S8=";

  ldflags = [
    "-w"
    "-s"
  ];
```
