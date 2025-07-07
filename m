From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exomizer: init at 3.1.2
Date: Mon, 07 Jul 2025 16:01:40 +0000
Message-ID: <423236.rc2190485393@nixpkgs.nixlore.dev>
In-Reply-To: <423236.patch.f6bb38a66fdd@nixpkgs.nixlore.dev>
References: <423236@nixpkgs.nixlore.dev> <423236.patch.f6bb38a66fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423236#discussion_r2190485393
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exomizer/package.nix b/pkgs/by-name/ex/exomizer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "Compress archives that can still be unpacked by 8-bit systems";
> +    homepage = "https://bitbucket.org/magli143/exomizer/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "exomizer";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Compress archives that can still be unpacked by 8-bit systems";
    homepage = "https://bitbucket.org/magli143/exomizer/";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ matthewcroughan ];
    mainProgram = "exomizer";
    platforms = lib.platforms.all;
  };
```
