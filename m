From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 13:24:56 +0000
Message-ID: <292694.rc1509965991@nixpkgs.nixlore.dev>
In-Reply-To: <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1509965991
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      You can even use phones and tablets as controllers via the free 'BombSquad Remote' app.
> +
> +      Bombs away!
> +    '';
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    maintainers = with maintainers; [ coffeeispower ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "bombsquad";
```

https://github.com/NixOS/nixpkgs/issues/277994
