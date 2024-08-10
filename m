From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: change the default value
Date: Sat, 10 Aug 2024 07:42:58 +0000
Message-ID: <332162.rc1712583792@nixpkgs.nixlore.dev>
In-Reply-To: <332162.patch.4a03ff8bc892@nixpkgs.nixlore.dev>
References: <332162@nixpkgs.nixlore.dev> <332162.patch.4a03ff8bc892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332162#discussion_r1712583792
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -26,17 +26,17 @@ let
> [...]
>      options = {
>        source_directories = mkOption {
> -        type = nullOr (listOf str);
> -        default = null;
> +        type = listOf str;
> +        default = [];
>          description = ''
>            List of source directories and files to backup. Globs and tildes are

```suggestion
          Required list of source directories and files to backup. Globs and tildes are
```
