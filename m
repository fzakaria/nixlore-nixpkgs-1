From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: change copy closure logic when copying from_host -> to_host
Date: Sat, 14 Dec 2024 00:42:00 +0000
Message-ID: <364698.rc1884682613@nixpkgs.nixlore.dev>
In-Reply-To: <364698.patch.11bbfac1c9f2@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev> <364698.patch.11bbfac1c9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698#discussion_r1884682613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
> @@ -101,6 +101,44 @@ ruff check --fix .
> [...]
> +improve the user experience. If they break your workflow in some way that is
> +not possible to fix, please open an issue and we can discuss a solution.
> +
> +- For `--build-host` and `--target-host`, `nixos-rebuild-ng` does not allocate
> +  a pseudo-TTY via SSH (e.g.: `ssh -t`) anymore. The reason for this is because
> +  pseudo-TTY breaks some expectations from SSH, like it mangles stdout and
> +  stderr, and can [break terminal
> +  output](https://github.com/NixOS/nixpkgs/issues/336967) in some situations.

```suggestion
  stderr, and can [break terminal output](https://github.com/NixOS/nixpkgs/issues/336967) in some situations.
```
please keep links searchable otherwise you'll never find it from a rendered doc :)
