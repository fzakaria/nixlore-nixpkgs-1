From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 12:24:19 +0000
Message-ID: <318673.rc1634769500@nixpkgs.nixlore.dev>
In-Reply-To: <318673.patch.d7e55e7d5498@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.patch.d7e55e7d5498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1634769500
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35246,19 +35246,27 @@ with pkgs;
> [...]
> -  vscodium-fhs = vscodium.fhs;
> -  vscodium-fhsWithPackages = vscodium.fhsWithPackages;
> +    vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
> +    vscode-oss = callPackage ../applications/editors/vscode/vscode-oss.nix { };
> +    vscodium-fhs = vscodium.fhs;
> +    vscodium-fhsWithPackages = vscodium.fhsWithPackages;
> +  })
> +  vscode vschde-fhs vscode-fhsWithPackages vscode-with-extensions

```suggestion
  vscode vscode-fhs vscode-fhsWithPackages vscode-with-extensions
```

typo, sorry.
