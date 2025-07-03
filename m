From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Thu, 03 Jul 2025 07:42:21 +0000
Message-ID: <421980.rc2182092551@nixpkgs.nixlore.dev>
In-Reply-To: <421980.patch.cf89abfad2c3@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev> <421980.patch.cf89abfad2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#discussion_r2182092551
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw-app/package.nix b/pkgs/by-name/ex/excalidraw-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    cp -r excalidraw-app/build $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/excalidraw/excalidraw/blob/${src.rev}/packages/excalidraw/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/excalidraw/excalidraw/blob/${finalAttrs.src.tag}/packages/excalidraw/CHANGELOG.md";
```
