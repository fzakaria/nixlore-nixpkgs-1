From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Wed, 14 May 2025 21:53:48 +0000
Message-ID: <407120.rc2089809775@nixpkgs.nixlore.dev>
In-Reply-To: <407120.r2841601021@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.r2841601021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2089809775
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchurl {
> +    inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
> +  };
> +
> +  meta = with lib; {
> +    description = ''
> +      Freelens is a free and open-source user interface designed for managing Kubernetes clusters. It provides a standalone application compatible with macOS, Windows, and Linux operating systems, making it accessible to a wide range of users. The application aims to simplify the complexities of Kubernetes management by offering an intuitive and user-friendly interface.
> +    '';

Description must be a single short sentence
```suggestion
    description = "Free IDE for Kubernetes";
    longDescription = ''
      Freelens is a free and open-source user interface designed for managing Kubernetes clusters. It provides a standalone application compatible with macOS, Windows, and Linux operating systems, making it accessible to a wide range of users. The application aims to simplify the complexities of Kubernetes management by offering an intuitive and user-friendly interface.
    '';
```
