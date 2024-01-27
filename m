From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rotki: init at 1.31.2
Date: Sat, 27 Jan 2024 17:58:34 +0000
Message-ID: <281781.rc1468543111@nixpkgs.nixlore.dev>
In-Reply-To: <281781.patch.ea417f8d9b92@nixpkgs.nixlore.dev>
References: <281781@nixpkgs.nixlore.dev> <281781.patch.ea417f8d9b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281781#discussion_r1468543111
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rotki/package.nix b/pkgs/by-name/ro/rotki/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    description = "The portfolio manager that protects your privacy.";
> +    longDescription = ''
> +      Rotki is an open source portfolio tracker, accounting and analytics tool that protects your privacy.
> +    '';
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ adamjedrzejewski ];
> +    platforms = [ "x86_64-linux" "aarch64-darwin" ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "rotki";
```
this should be the string of the binary name instead of pname, since the pname sometimes might change.
