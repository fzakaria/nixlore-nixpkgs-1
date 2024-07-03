From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Wed, 03 Jul 2024 20:08:14 +0000
Message-ID: <320806.rc1664711286@nixpkgs.nixlore.dev>
In-Reply-To: <320806.rc1664710414@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev> <320806.rc1664710414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r1664711286
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "PlayDate SDK";
> +    homepage = "https://play.date";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ atomicptr ];
> +    platforms = ["x86_64-linux"];
> +  };

```suggestion
  meta = {
    description = "PlayDate SDK";
    homepage = "https://play.date";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ atomicptr ];
    platforms = ["x86_64-linux"];
  };
```
