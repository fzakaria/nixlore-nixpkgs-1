From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.6.1
Date: Mon, 04 Mar 2024 23:04:38 +0000
Message-ID: <292579.rc1511908537@nixpkgs.nixlore.dev>
In-Reply-To: <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev> <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579#discussion_r1511908537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-w"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rubenv/sql-migrate";
> +    description = "A SQL schema migration tool for Go programs";

```suggestion
    description = "SQL schema migration tool for Go programs";
```
see contributing guide
