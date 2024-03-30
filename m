From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Sat, 30 Mar 2024 12:14:57 +0000
Message-ID: <269460.rc1545323347@nixpkgs.nixlore.dev>
In-Reply-To: <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1545323347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pghero/package.nix b/pkgs/by-name/pg/pghero/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    tests = {
> +      inherit (nixosTests) pghero;
> +    };
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/ankane/pghero";
> +    description = "A performance dashboard for Postgres";

```suggestion
    description = "Performance dashboard for Postgres";
```
