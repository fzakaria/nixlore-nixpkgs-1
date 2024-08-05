From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-vec: init at v0.1.1
Date: Mon, 05 Aug 2024 07:36:50 +0000
Message-ID: <332082.rc1703672086@nixpkgs.nixlore.dev>
In-Reply-To: <332082.patch.8e384f217d89@nixpkgs.nixlore.dev>
References: <332082@nixpkgs.nixlore.dev> <332082.patch.8e384f217d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332082#discussion_r1703672086
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-vec/package.nix b/pkgs/by-name/sq/sqlite-vec/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      "dist/libsqlite_vec0${stdenv.hostPlatform.extensions.staticLibrary}" \
> +      "dist/vec0${stdenv.hostPlatform.extensions.sharedLibrary}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "vector search SQLite extension that runs anywhere";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) the description should start with a capital letter:
```suggestion
    description = "Vector search SQLite extension that runs anywhere";
```
