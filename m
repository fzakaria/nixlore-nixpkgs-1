From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Thu, 04 Jan 2024 13:42:52 +0000
Message-ID: <278498.rc1441762505@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1441762505
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --add-flags "-jar $out/share/bytecode-viewer/bytecode-viewer.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://bytecodeviewer.com";
> +    description = "A lightweight user-friendly Java/Android Bytecode Viewer, Decompiler & More.";

https://github.com/NixOS/nixpkgs/blob/4cdde2bb35340a5b33e4a04e3e5b28d219985b7e/pkgs/README.md#meta-attributes

> - `meta.description` must: 
>   - [...]
>   - Not end with a period (or any punctuation for that matter).

```suggestion
    description = "A lightweight user-friendly Java/Android Bytecode Viewer, Decompiler & More";
```
