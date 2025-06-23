From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netbox_4_3: init at 4.3.2
Date: Mon, 23 Jun 2025 11:01:12 +0000
Message-ID: <414367.rc2161330227@nixpkgs.nixlore.dev>
In-Reply-To: <414367.patch.142421f15564@nixpkgs.nixlore.dev>
References: <414367@nixpkgs.nixlore.dev> <414367.patch.142421f15564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414367#discussion_r2161330227
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_3/package.nix b/pkgs/by-name/ne/netbox_4_3/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +        drf-spectacular-sidecar
> +        feedparser
> +        jinja2
> +        markdown
> +        mkdocs-material
> +        mkdocs-material-extensions
> +        mkdocstrings
> +        mkdocstrings-python

I think these should go into `nativeBuildInputs`. IIRC, they're used for building the docs, and so needed only during the build.
