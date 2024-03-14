From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.anonymizer: init at 1.3.1; add me & osnyx to flyingcircus team
Date: Thu, 14 Mar 2024 00:07:20 +0000
Message-ID: <292533.rc1524049655@nixpkgs.nixlore.dev>
In-Reply-To: <292533.patch.b4f8ebd2955e@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev> <292533.patch.b4f8ebd2955e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533#discussion_r1524049655
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
> @@ -0,0 +1,32 @@
> [...]
> +    echo "This script is deprecated by upstream. To use the new script,"
> +    echo "please install pkgs.pg-dump-anon."
> +    exit 1
> +    EOF
> +  '';
> +
> +  meta = pg-dump-anon.meta // {
> +    description = "postgresql_anonymizer is an extension to mask or replace personally identifiable information (PII) or commercially sensitive data from a PostgreSQL database.";

nitpick
```suggestion
    description = "Extension to mask or replace personally identifiable information (PII) or commercially sensitive data from a PostgreSQL database";
```
