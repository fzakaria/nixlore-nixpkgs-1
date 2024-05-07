From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valuta: init at 1.2.0
Date: Tue, 07 May 2024 12:41:46 +0000
Message-ID: <309313.rc1592416552@nixpkgs.nixlore.dev>
In-Reply-To: <309313.patch.35986db01d2c@nixpkgs.nixlore.dev>
References: <309313@nixpkgs.nixlore.dev> <309313.patch.35986db01d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309313#discussion_r1592416552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valuta/package.nix b/pkgs/by-name/va/valuta/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "This is a simple application for converting currencies, with support for various APIs";
> +    homepage = "https://github.com/ideveCore/Valuta";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

See https://github.com/ideveCore/Valuta?tab=readme-ov-file#license
