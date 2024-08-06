From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-delinker-extension: init at 0.4.0
Date: Tue, 06 Aug 2024 15:17:11 +0000
Message-ID: <328947.rc1705723059@nixpkgs.nixlore.dev>
In-Reply-To: <328947.patch.459f120b6884@nixpkgs.nixlore.dev>
References: <328947@nixpkgs.nixlore.dev> <328947.patch.459f120b6884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328947#discussion_r1705723059
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      data = ./deps.json;
> +    };
> +
> +    meta = {
> +      description = "Ghidra extension for delinking executables back to object files";
> +      homepage = "https://github.com/boricj/ghidra-delinker-extension";
> +      license = lib.licenses.asl20;
> +      maintainers = [ lib.maintainers.jchw ];

```suggestion
      maintainers = [ lib.maintainers.jchw ];
      platforms = lib.platforms.unix;
```
