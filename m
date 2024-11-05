From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-expr: init at 1.1.3
Date: Tue, 05 Nov 2024 15:12:53 +0000
Message-ID: <353548.rc1829532748@nixpkgs.nixlore.dev>
In-Reply-To: <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
References: <353548@nixpkgs.nixlore.dev> <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353548#discussion_r1829532748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-expr/package.nix b/pkgs/by-name/ar/argo-expr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-HGmJVxmAj9ijsWX+qJ7J9l3uO7WvXtRU2gvx2G7N7/M=";
> +
> +  meta = with lib; {
> +    description = "Argo expression tester";
> +    homepage = "https://github.com/blacha/argo-expr";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ l0b0 ];
> +    mainProgram = "argo-expr";

```suggestion
  meta = {
    description = "Argo expression tester";
    homepage = "https://github.com/blacha/argo-expr";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ l0b0 ];
    mainProgram = "argo-expr";
```
