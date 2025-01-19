From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Sun, 19 Jan 2025 14:08:01 +0000
Message-ID: <366194.rc1921563196@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900815950@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900815950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1921563196
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +      --replace-fail \
> +        '#!/usr/bin/env python3' \
> +        '#!${lib.getExe generate_env}'
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "sql"

I removed the `sql` and `lua` outputs and put the files in the `out` output instead.
