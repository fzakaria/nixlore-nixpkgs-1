From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 14:12:21 +0000
Message-ID: <287497.rc1484374384@nixpkgs.nixlore.dev>
In-Reply-To: <287497.r1872495616@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.r1872495616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484374384
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "one-click-backup";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "dev-nis";
> +    repo = "nis-one-click-backup-qt";
> +    rev = "9a1ca839ca511d55716ffc8898e5d9ec9449ef18"; #version;

```suggestion
    rev = finalAttrs.version;
```
