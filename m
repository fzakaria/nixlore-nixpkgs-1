From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mixxc: init at 0.2.2
Date: Tue, 23 Apr 2024 15:43:10 +0000
Message-ID: <305497.rc1576486087@nixpkgs.nixlore.dev>
In-Reply-To: <305497.patch.a935d6312a92@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev> <305497.patch.a935d6312a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497#discussion_r1576486087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ("--features=" + builtins.concatStringsSep "," features)
> +  ];
> +
> +  nativeBuildInputs = [pkg-config installShellFiles];
> +
> +  buildInputs = [
> +    pkg-config
> +    libpulseaudio.dev

```suggestion
    libpulseaudio
```

`.dev` is already assumed in `buildInputs`.
