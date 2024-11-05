From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Tue, 05 Nov 2024 04:15:34 +0000
Message-ID: <345810.rc1828700927@nixpkgs.nixlore.dev>
In-Reply-To: <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1828700927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  build-system =
> +    (with python3Packages; [
> +      hatch-vcs
> +      hatchling
> +      pip
> +    ])
> +    ++ [ installShellFiles ];

```suggestion
  build-system = with python3Packages; [
      hatch-vcs
      hatchling
      pip
    ];

  nativeBuildInputs = [ installShellFiles ];
```

Apply format.
