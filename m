From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nstool: init at 1.9.0
Date: Wed, 31 Jul 2024 12:42:49 +0000
Message-ID: <330710.rc1698445146@nixpkgs.nixlore.dev>
In-Reply-To: <330710.patch.3f900de54047@nixpkgs.nixlore.dev>
References: <330710@nixpkgs.nixlore.dev> <330710.patch.3f900de54047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330710#discussion_r1698445146
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ns/nstool/package.nix b/pkgs/by-name/ns/nstool/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "General purpose reading/extraction tool for Nintendo Switch file formats";
> +    homepage = "https://github.com/jakcron/nstool";
> +    license = lib.licenses.mit;
> +    mainProgram = "nstool";
> +    maintainers = with lib.maintainers; [ diadatp ];
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
