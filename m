From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 14:19:52 +0000
Message-ID: <287497.rc1486248906@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1486244992@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1486244992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1486248906
X-GitHub-Login: dev-nis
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

I knew I had to change that, but for some reason I don't understand, nix doesn't complain about this on my build machine. That's really strange.
