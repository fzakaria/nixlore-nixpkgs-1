From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Sun, 28 Jan 2024 10:03:50 +0000
Message-ID: <278951.rc1468808391@nixpkgs.nixlore.dev>
In-Reply-To: <278951.rc1468698043@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.rc1468698043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1468808391
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +, gtk4
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "errands";
> +  version = "45.1.3";
> +
> +  format = "meson";

Yes, it works, good point
