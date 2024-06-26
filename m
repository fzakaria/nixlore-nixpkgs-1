From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.5.7
Date: Wed, 26 Jun 2024 02:31:05 +0000
Message-ID: <322431.rc1653843370@nixpkgs.nixlore.dev>
In-Reply-To: <322431.patch.522265e23713@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev> <322431.patch.522265e23713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431#discussion_r1653843370
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    hash = "sha256-VIRxn+iHkJSzlX/RB4DsCHgB4+pGM3rJ2SE5ZAJwGwE=";
> +  };
> +
> +  dontConfigure = true;
> +
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg ];

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    makeWrapper
  ];
```
