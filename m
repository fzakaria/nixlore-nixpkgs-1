From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: edk2: overrideAttrs not working
Date: Fri, 13 Jun 2025 21:01:08 +0000
Message-ID: <416414.c2971671970@nixpkgs.nixlore.dev>
In-Reply-To: <416414@nixpkgs.nixlore.dev>
References: <416414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416414#issuecomment-2971671970
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     })).override
>       {
>         buildPackages = buildPackages // {
>           edk2 = some-edk2;
>           openssl = openssl_3;
>         };
>       };
> ```

Yes, that works indeed, thanks! 😊
