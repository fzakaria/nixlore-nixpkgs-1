From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Thu, 29 Aug 2024 02:37:16 +0000
Message-ID: <313991.rc1735493117@nixpkgs.nixlore.dev>
In-Reply-To: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1735493117
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +
> +buildGoModule rec {
> +  pname = "xgen";
> +
> +  # This is a pseudoversion including the fetch date and git hash.
> +  # The upstream project does not provide official releases or version tags.
> +  version = "v0-unstable-2023-07-02";

```suggestion
  version = "0-unstable-2023-07-02";
```

The `0-unstable-` versioning is well-established and does not require explaining. Additionally, according to the naming guidelines, the `version` MUST start with a number. You cannot prefix said number with a `v`.
