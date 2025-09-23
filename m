From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Tue, 23 Sep 2025 20:52:05 +0000
Message-ID: <395534.rc2373422871@nixpkgs.nixlore.dev>
In-Reply-To: <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2373422871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    homepage = "https://homestuck.giovanh.com/unofficial-homestuck-collection/";
> +    changelog = "https://github.com/GiovanH/unofficial-homestuck-collection/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      kenshineto
> +    ];
> +    mainProgram = "unofficial-homestuck-collection";
> +    # TODO: kenshineto: macos support, i dont own a mac

```suggestion
```
