From: "mobid" <mobid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Mon, 12 Jan 2026 18:23:54 +0000
Message-ID: <410234.rc2683395994@nixpkgs.nixlore.dev>
In-Reply-To: <410234.rc2671514636@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.rc2671514636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2683395994
X-GitHub-Login: mobid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-cairo-next/package.nix b/pkgs/by-name/gu/guile-cairo-next/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  automake,
> +  texinfo,
> +  gettext,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "guile-cairo-next";
> +  version = "1.11.2-next";

Thanks, done.
