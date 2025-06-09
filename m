From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmc-tools: init at 3.0.4
Date: Mon, 09 Jun 2025 14:59:57 +0000
Message-ID: <412421.rc2135890016@nixpkgs.nixlore.dev>
In-Reply-To: <412421.patch.50de51ffa70d@nixpkgs.nixlore.dev>
References: <412421@nixpkgs.nixlore.dev> <412421.patch.50de51ffa70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412421#discussion_r2135890016
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmc-tools/package.nix b/pkgs/by-name/bm/bmc-tools/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "RDP Bitmap Cache parser";
> +    homepage = "https://github.com/ANSSI-FR/bmc-tools";
> +    license = lib.licenses.cecill21;
> +    platforms = lib.platforms.all;

```suggestion
```

`buildPythonApplication` sets available platforms
