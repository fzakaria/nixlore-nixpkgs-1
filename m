From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Tue, 15 Oct 2024 09:13:46 +0000
Message-ID: <348012.rc1800765236@nixpkgs.nixlore.dev>
In-Reply-To: <348012.patch.99c5c62f3959@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev> <348012.patch.99c5c62f3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#discussion_r1800765236
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -3,38 +3,42 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-7sG6i1WusNuCpuaojFXhSfPWCA2/nzHXvMF29ApGTDg=";
> +    hash = "sha256-sCN17Q98TWhscNTCItuarrpbs6sMVAZYXwka8pUzq28=";
>    };
>  
> -  build-system = [ setuptools ];
> +  nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
