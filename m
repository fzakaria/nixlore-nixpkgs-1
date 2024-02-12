From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 14:16:59 +0000
Message-ID: <287497.rc1486244992@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1486244992
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "one-click-backup";
> +  version = "1.2.2.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "dev-nis";
> +    repo = "nis-one-click-backup-qt";
> +    rev = finalAttrs.version;
> +    hash = "sha256-JbgmfKEpKRj/ph8dkW0IRulmAhk6Dwv/1Z4j3hUgPXk=";

```
error: hash mismatch in fixed-output derivation '/nix/store/c4v512z51l29bh34avhq53hbbjgh4ak3-source.drv':
         specified: sha256-JbgmfKEpKRj/ph8dkW0IRulmAhk6Dwv/1Z4j3hUgPXk=
            got:    sha256-F+gA+Z4gZoNJYdy28uIjqiJcwcNsyUzl6BXsiIZO0gE=
```

```suggestion
    hash = "sha256-F+gA+Z4gZoNJYdy28uIjqiJcwcNsyUzl6BXsiIZO0gE=";
```
