From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.anonymizer: init at 1.3.1; add me & osnyx to flyingcircus team
Date: Wed, 13 Mar 2024 23:08:58 +0000
Message-ID: <292533.rc1524015854@nixpkgs.nixlore.dev>
In-Reply-To: <292533.patch.0cdaede1444c@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev> <292533.patch.0cdaede1444c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533#discussion_r1524015854
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pg_anonymizer.nix b/nixos/tests/pg_anonymizer.nix
> @@ -0,0 +1,94 @@
> [...]
> +        Expecting to find a CSV (for pg_dump_anon) or TSV (for pg_dump) structure, looking like
> +
> +            COPY public.player ...
> +            1,Shields,
> +            2,Salazar,
> +            \.
> +
> +        in the given dump (the commas are tabs in case of pg_dump).

It's a bit wild that pg_dump and pg_dump_anon appear to use different formats, but I guess that's not your fault.
