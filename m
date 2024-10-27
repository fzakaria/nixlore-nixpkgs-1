From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-pip-generator: init at unstable-2023-11-27
Date: Sun, 27 Oct 2024 14:50:32 +0000
Message-ID: <274751.rc1818117127@nixpkgs.nixlore.dev>
In-Reply-To: <274751.patch.4ab2df8e17df@nixpkgs.nixlore.dev>
References: <274751@nixpkgs.nixlore.dev> <274751.patch.4ab2df8e17df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274751#discussion_r1818117127
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-pip-generator/package.nix b/pkgs/by-name/fl/flatpak-pip-generator/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp flatpak-pip-generator $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Automatically generates flatpak-builder manifest from a pip package name";
> +    licenses = with licenses; [ mit ];

```suggestion
    license = with licenses; [ mit ];
```
