From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Tue, 27 Aug 2024 00:28:19 +0000
Message-ID: <337557.rc1731971733@nixpkgs.nixlore.dev>
In-Reply-To: <337557.patch.7855201741d7@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev> <337557.patch.7855201741d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#discussion_r1731971733
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fragment-mono/package.nix b/pkgs/by-name/fr/fragment-mono/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -Dm644 fonts/ttf/*.ttf -t $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/weiweihuanghuang/fragment-mono";
> +    description = "Helvetica Monospace Coding Font";

```suggestion
    changelog = "https://github.com/weiweihuanghuang/fragment-mono/releases/tag/${finalAttrs.version}";
    description = "Helvetica Monospace Coding Font";
```
