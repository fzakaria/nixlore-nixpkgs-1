From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sun, 27 Apr 2025 05:11:11 +0000
Message-ID: <394476.rc2062264704@nixpkgs.nixlore.dev>
In-Reply-To: <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2062264704
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cp ${icon} $out/share/icons/hicolor/scalable/apps/cutentr.svg
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A 3DS streaming client for Linux";
> +    homepage = "https://gitlab.com/BoltsJ/cuteNTR";
> +    license = lib.licenses.gpl3Only;

this should plus b/c the source code contains the or later version part
```suggestion
    license = lib.licenses.gpl3Plus;
```
