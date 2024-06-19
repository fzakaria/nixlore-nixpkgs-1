From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] container-structure-test: init at 1.18.1
Date: Wed, 19 Jun 2024 15:05:23 +0000
Message-ID: <316449.rc1646360705@nixpkgs.nixlore.dev>
In-Reply-To: <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
References: <316449@nixpkgs.nixlore.dev> <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316449#discussion_r1646360705
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/GoogleContainerTools/container-structure-test";
> +    description = "The Container Structure Tests provide a powerful framework to validate the structure of a container image.";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rubenhoenle ];
> +    platforms = builtins.attrNames sources;
> +    mainProgram = "container-structure-test";

```suggestion
    mainProgram = "container-structure-test";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
