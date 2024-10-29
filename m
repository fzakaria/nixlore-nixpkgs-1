From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyamlboot: init at 1.0.0
Date: Tue, 29 Oct 2024 08:31:17 +0000
Message-ID: <352028.rc1820339924@nixpkgs.nixlore.dev>
In-Reply-To: <352028.rc1820233628@nixpkgs.nixlore.dev>
References: <352028@nixpkgs.nixlore.dev> <352028.rc1820233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352028#discussion_r1820339924
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyamlboot/package.nix b/pkgs/by-name/py/pyamlboot/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "https://github.com/superna9999/pyamlboot";
> +    license = with lib.licenses; [
> +      asl20
> +      gpl2Only
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "boot-g12.py";

It was a mistake from my end.
