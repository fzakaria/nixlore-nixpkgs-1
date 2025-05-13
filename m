From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Tue, 13 May 2025 23:44:39 +0000
Message-ID: <406685.rc2087777362@nixpkgs.nixlore.dev>
In-Reply-To: <406685.patch.cb6df4cf6196@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev> <406685.patch.cb6df4cf6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#discussion_r2087777362
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/with-config.nix b/pkgs/by-name/tr/treefmt/with-config.nix
> @@ -1,32 +1,29 @@
> [...]
> -      $treefmtExe \
> -      $out/bin/treefmt \
> -      --prefix PATH : "$binPath" \
> -      --add-flags "--config-file $configFile"
> -  ''
> +
> +/**
> +  Wrap treefmt, configured  using structured settings.

```suggestion
  Wrap treefmt, configured using structured settings.
```
