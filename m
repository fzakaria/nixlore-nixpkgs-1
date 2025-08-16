From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Sat, 16 Aug 2025 00:31:46 +0000
Message-ID: <397937.rc2280067514@nixpkgs.nixlore.dev>
In-Reply-To: <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev> <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#discussion_r2280067514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    mkdir -p $out/bin ${hopDir}
> +    unzip assemblies/client/target/hop-client-${version}.zip -d ${hopDir}
> +
> +    ${lib.concatMapStringsSep "\n" wrapHopTool hopTools}
> +  '';
> +
> +  meta = {
> +    description = "A data integration platform";

```suggestion
    description = "Data integration platform";
```
Not start with the definite or an indefinite article
