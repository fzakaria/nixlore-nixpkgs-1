From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyamlboot: init at 1.0.0
Date: Tue, 29 Oct 2024 07:26:01 +0000
Message-ID: <352028.rc1820232918@nixpkgs.nixlore.dev>
In-Reply-To: <352028.patch.615ba6a5fdab@nixpkgs.nixlore.dev>
References: <352028@nixpkgs.nixlore.dev> <352028.patch.615ba6a5fdab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352028#discussion_r1820232918
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyamlboot/package.nix b/pkgs/by-name/py/pyamlboot/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      asl20
> +      gpl2Only
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "boot-g12.py";
> +  };
> +

```suggestion
```
