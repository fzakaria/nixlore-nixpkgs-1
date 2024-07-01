From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Mon, 01 Jul 2024 12:23:15 +0000
Message-ID: <323762.rc1660969384@nixpkgs.nixlore.dev>
In-Reply-To: <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev> <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1660969384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    description = "Generate random passphrases";
> +    homepage = "https://github.com/sts10/phraze";
> +    changelog = "https://github.com/sts10/phraze/releases/tag/v${version}";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ x123 ];
> +    mainProgram = "phraze";
> +  };

```suggestion
  meta = {
    description = "Generate random passphrases";
    homepage = "https://github.com/sts10/phraze";
    changelog = "https://github.com/sts10/phraze/releases/tag/v${version}";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ x123 ];
    mainProgram = "phraze";
  };
```
