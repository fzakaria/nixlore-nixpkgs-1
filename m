From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.bash-language-server: remove attribute
Date: Fri, 14 Jun 2024 20:40:40 +0000
Message-ID: <319882.rc1640335419@nixpkgs.nixlore.dev>
In-Reply-To: <319882.patch.27881a44ceaf@nixpkgs.nixlore.dev>
References: <319882@nixpkgs.nixlore.dev> <319882.patch.27881a44ceaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319882#discussion_r1640335419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -40,13 +40,6 @@ final: prev: {
> [...]
>  
> -  bash-language-server = prev.bash-language-server.override {
> -    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
> -    postInstall = ''
> -      wrapProgram "$out/bin/bash-language-server" \
> -        --prefix PATH : ${lib.makeBinPath [ pkgs.shellcheck ]}
> -    '';
> -  };

```suggestion
```
