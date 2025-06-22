From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleon-cli: init at 2.0.0-unstable-2025-08-04
Date: Sun, 22 Jun 2025 02:32:03 +0000
Message-ID: <418420.rc2160203718@nixpkgs.nixlore.dev>
In-Reply-To: <418420.patch.5d9bf3bf5d2e@nixpkgs.nixlore.dev>
References: <418420@nixpkgs.nixlore.dev> <418420.patch.5d9bf3bf5d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418420#discussion_r2160203718
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      prompt-toolkit
> +      pyserial
> +    ];
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "chameleon-cli";
> +  version = "dev-unstable-2025-04-21";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "0-unstable-2025-04-21";
```
