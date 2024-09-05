From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: init at 0.6.1
Date: Thu, 05 Sep 2024 03:03:12 +0000
Message-ID: <337931.rc1744740289@nixpkgs.nixlore.dev>
In-Reply-To: <337931.patch.110d71aa9837@nixpkgs.nixlore.dev>
References: <337931@nixpkgs.nixlore.dev> <337931.patch.110d71aa9837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337931#discussion_r1744740289
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    makeWrapper ${lib.getExe electron} $out/bin/sieve-editor-gui \
> +      --add-flags $out/electron/resources/main_esm.js
> +  '';
> +
> +  meta = with lib; {
> +    description = "GUI Sieve editor";
> +    homepage = "https://github.com/thsmi/sieve";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.agpl3Only;
```

https://github.com/thsmi/sieve?tab=readme-ov-file#license
