From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cratedb: init at 5.9.5
Date: Sun, 08 Dec 2024 02:06:55 +0000
Message-ID: <359693.rc1874597077@nixpkgs.nixlore.dev>
In-Reply-To: <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev> <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693#discussion_r1874597077
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      CrateDB's blazing-fast distributed query execution engine parallelizes query workloads across
> +      the whole cluster.
> +    '';
> +    homepage = "https://cratedb.com/database";
> +    changelog = "https://cratedb.com/docs/crate/reference/en/latest/appendices/release-notes/${version}.html";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    inherit (jdk.meta) platforms;

```suggestion
```
The builder [sets this for us](https://github.com/NixOS/nixpkgs/blob/7c80d8a1c2ae0d7e6a2aab554aad87b36a8f7486/pkgs/by-name/ma/maven/build-maven-package.nix#L103)
