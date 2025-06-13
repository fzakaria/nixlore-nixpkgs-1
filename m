From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: init at 1.2.1
Date: Fri, 13 Jun 2025 06:59:02 +0000
Message-ID: <410593.rc2144337209@nixpkgs.nixlore.dev>
In-Reply-To: <410593.rc2143804277@nixpkgs.nixlore.dev>
References: <410593@nixpkgs.nixlore.dev> <410593.rc2143804277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410593#discussion_r2144337209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    glib
> +    libseccomp
> +    lcms2
> +    gtk4
> +    cairo

Removing cairo and glib still results in a successful build , I haven't come across fontconfig though. Implemented this change.
