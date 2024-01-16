From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Tue, 16 Jan 2024 12:24:27 +0000
Message-ID: <278454.rc1453356033@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1453356033
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  checkInputs = with python3Packages; [
> +    pytestCheckHook
> +  ];
> +
> +  passthru = {
> +    inherit python3;
> +    inherit (nixosTests) mealie;

```suggestion
    tests = {
      inherit (nixosTests) mealie;
    };
```
