From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 06 Jan 2025 12:47:56 +0000
Message-ID: <366194.rc1904112340@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900762852@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900762852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1904112340
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +        '#!${lib.getExe generate_env}'
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "sql"
> +    "lua"
> +    "get_external_data"

The script is called `get-external-data.py`, so I named the output `get_external_data`. The output does not directly contain the external data but only a script that knows how to "get" it. Do you still think that I should rename it?
