From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-japanese: init at 0-unstable-2023-08-02
Date: Sun, 06 Oct 2024 01:47:12 +0000
Message-ID: <295849.rc1788805942@nixpkgs.nixlore.dev>
In-Reply-To: <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
References: <295849@nixpkgs.nixlore.dev> <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295849#discussion_r1788805942
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-japanese/package.nix b/pkgs/by-name/ri/rime-japanese/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Layout for typing in Japanese with RIME";
> +    homepage = "https://github.com/gkovacs/rime-japanese";
> +    license = licenses.free; # awaiting response from gkovacs/rime-japanese#6, presumably free

Projects without a license should be presumed unfree: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
    license = licenses.unfree; # awaiting response from gkovacs/rime-japanese#6
```
