From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.linol: 0.6 -> 0.10
Date: Sun, 08 Jun 2025 23:53:50 +0000
Message-ID: <399596.rc2134860402@nixpkgs.nixlore.dev>
In-Reply-To: <399596.patch.cf237709aec6@nixpkgs.nixlore.dev>
References: <399596@nixpkgs.nixlore.dev> <399596.patch.cf237709aec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399596#discussion_r2134860402
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
> @@ -1,37 +1,43 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "LSP server library";
> -    license = licenses.mit;
> -    maintainers = [ maintainers.ulrikstrid ];
>      homepage = "https://github.com/c-cube/linol";
> +    changelog = "https://github.com/c-cube/linol/releases/tag/v${version}";

```suggestion
    changelog = "https://raw.githubusercontent.com/c-cube/linol/refs/tags/v${version}/CHANGES.md";
```

It would be easier to handle if the changelog were in plain text format.
