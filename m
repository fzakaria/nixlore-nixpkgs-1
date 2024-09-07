From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuetsy: init at 0.1.11
Date: Sat, 07 Sep 2024 07:59:44 +0000
Message-ID: <340223.rc1747998796@nixpkgs.nixlore.dev>
In-Reply-To: <340223.patch.4b63e22d9de0@nixpkgs.nixlore.dev>
References: <340223@nixpkgs.nixlore.dev> <340223.patch.4b63e22d9de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340223#discussion_r1747998796
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuetsy/package.nix b/pkgs/by-name/cu/cuetsy/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-CDa7ZfbVQOIt24VZTy4j0Dn24nolmYa0h9zgrJ3QTeY=";
> +
> +  meta = with lib; {
> +    description = "Experimental CUE->TypeScript exporter";
> +    homepage = "https://github.com/grafana/cuetsy";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bryanhonof ];
> +    mainProgram = "cuetsy";

```suggestion
  meta = {
    description = "Experimental CUE->TypeScript exporter";
    homepage = "https://github.com/grafana/cuetsy";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ bryanhonof ];
    mainProgram = "cuetsy";
```
