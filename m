From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Fri, 16 May 2025 17:26:08 +0000
Message-ID: <399271.rc2093434676@nixpkgs.nixlore.dev>
In-Reply-To: <399271.patch.e2aca927512f@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.patch.e2aca927512f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2093434676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    libepoxy
> +    gtk4
> +    glib
> +    gtk3

I do not see why it would require GTK 3
