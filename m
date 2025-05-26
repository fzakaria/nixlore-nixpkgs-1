From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:00:31 +0000
Message-ID: <411030.rc2106688875@nixpkgs.nixlore.dev>
In-Reply-To: <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106688875
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -Dm644 $src/LICENSE.txt $out/share/licenses/${finalAttrs.pname}/LICENSE
> +  '';
> +
> +  meta = {
> +    description = "Boot Editor for (U)EFI based systems.";
> +    homepage = "https://github.com/Neverous/efibooteditor";
> +    changelog = "https://github.com/Neverous/efibooteditor/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.lgpl3Plus;
```

https://github.com/search?q=repo%3ANeverous%2Fefibooteditor%20gpl&type=code
