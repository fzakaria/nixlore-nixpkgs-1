From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Thu, 09 Jan 2025 00:43:31 +0000
Message-ID: <369861.rc1908042621@nixpkgs.nixlore.dev>
In-Reply-To: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev> <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#discussion_r1908042621
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp protonhax $out/bin/protonhax
> +
> +    wrapProgram $out/bin/protonhax \
> +      --prefix PATH : ${lib.makeBinPath [ bash ]}
> +  '';
> +}

```suggestion

  passthru.updateScript = nix-update-script { };
})
```
