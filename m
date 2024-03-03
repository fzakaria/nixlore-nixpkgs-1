From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.6.1
Date: Sun, 03 Mar 2024 22:27:17 +0000
Message-ID: <292579.rc1510413866@nixpkgs.nixlore.dev>
In-Reply-To: <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev> <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579#discussion_r1510413866
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rubenv/sql-migrate";
> +    description = "A SQL schema migration tool for Go programs";
> +    sourceProvenance = [ sourceTypes.fromSource ];

[As per the manual](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance):

> A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

```suggestion
```
