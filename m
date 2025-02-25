From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Tue, 25 Feb 2025 14:37:15 +0000
Message-ID: <385023.rc1969913838@nixpkgs.nixlore.dev>
In-Reply-To: <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev> <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#discussion_r1969913838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    chmod +x $out/bin/vackup
> +
> +    wrapProgram $out/bin/vackup \
> +      --prefix PATH : ${lib.makeBinPath [ docker ]}
> +  '';
> +
> +  meta = {
> +    description = "A shell script to backup and restore Docker volumes";

```suggestion
    description = "Shell script to backup and restore Docker volumes";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
