From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sun, 25 Feb 2024 12:57:28 +0000
Message-ID: <291346.rc1501816086@nixpkgs.nixlore.dev>
In-Reply-To: <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1501816086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp $src $out/lib/silverbullet.js
> +    printf '#!/usr/bin/env sh\nexec %s run -A --unstable-kv --unstable-worker-options %s "$@"\n' "${deno}/bin/deno" "$out/lib/silverbullet.js" > $out/bin/silverbullet
> +    chmod +x $out/bin/silverbullet
> +  '';
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${version}/website/CHANGELOG.md";
> +    description = "Silverbullet - An open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";

```suggestion
    description = "An open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
```
