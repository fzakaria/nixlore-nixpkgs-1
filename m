From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: init at 1.2.1
Date: Fri, 13 Jun 2025 06:28:51 +0000
Message-ID: <410593.rc2144297746@nixpkgs.nixlore.dev>
In-Reply-To: <410593.rc2143801464@nixpkgs.nixlore.dev>
References: <410593@nixpkgs.nixlore.dev> <410593.rc2143801464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410593#discussion_r2144297746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    libseccomp
> +    lcms2
> +    gtk4
> +    cairo
> +  ] ++ lib.optionals withIntrospection [ gobject-introspection ];

I'll leave this up to the nixpkgs maintainer to decide since it's a style thing I'm not sure about.
