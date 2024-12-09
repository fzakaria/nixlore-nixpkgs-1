From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 00:28:04 +0000
Message-ID: <362907.rc1875120728@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875120728
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests) immich-public-proxy;
> +  };
> +
> +  meta = {
> +    description = "Share your Immich photos and albums in a safe way without exposing your Immich instance to the public.";

```suggestion
    description = "Share your Immich photos and albums in a safe way without exposing your Immich instance to the public";
```
see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
