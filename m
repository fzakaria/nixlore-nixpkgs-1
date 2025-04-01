From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 13:23:28 +0000
Message-ID: <395160.rc2022850020@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2022850020
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,98 @@ rec {
> [...]
> +    ```
> +
> +    # Examples
> +    :::{.example}
> +    ## `lib.attrsets.mapAttrsToListRecursive` usage example
> +
> +    ```nix
> +    mapAttrsRecursive (path: value: "${concatStringsSep "." path}=${value}")

```suggestion
    mapAttrsToListRecursive (path: value: "${concatStringsSep "." path}=${value}")
```
