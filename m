From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.9.0 -> 0.9.1, add updateScript
Date: Thu, 16 May 2024 21:39:09 +0000
Message-ID: <312304.rc1604069441@nixpkgs.nixlore.dev>
In-Reply-To: <312304.patch.73861211016f@nixpkgs.nixlore.dev>
References: <312304@nixpkgs.nixlore.dev> <312304.patch.73861211016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312304#discussion_r1604069441
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/twm/default.nix b/pkgs/tools/misc/twm/default.nix
> @@ -5,24 +5,27 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {
>      description = "A customizable workspace manager for tmux";

Indefinite articles at the beginning of the package description provide no value.
```suggestion
    description = "Customizable workspace manager for tmux";
```
