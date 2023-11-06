From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit-queue: init at 0.0.1
Date: Mon, 06 Nov 2023 20:25:50 +0000
Message-ID: <265922.rc1383942173@nixpkgs.nixlore.dev>
In-Reply-To: <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
References: <265922@nixpkgs.nixlore.dev> <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265922#discussion_r1383942173
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerrit-queue/package.nix b/pkgs/by-name/ge/gerrit-queue/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-zXB5vre/Vr7UOyeMnf2RCtMKm+v5RENH7kGPr/2o7mI=";
> +  };
> +  vendorHash = "sha256-+Ig4D46NphzpWKXO23Haea9EqVtpda8v9zLPJkbe3bQ=";
> +
> +  meta = with lib; {
> +    description = "Gerrit submit bot";
> +    homepage = "https://github.com/tweag/gerrit-queue";
> +    license = licenses.asl20;

```suggestion
    license = licenses.asl20;
    mainProgram = "gerrit-queue";
```
