From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Thu, 01 May 2025 10:03:02 +0000
Message-ID: <402304.rc2070116722@nixpkgs.nixlore.dev>
In-Reply-To: <402304.patch.189dd476d41f@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev> <402304.patch.189dd476d41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#discussion_r2070116722
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -7,6 +7,38 @@
> [...]
> +        - pkgs/by-name/to/tor-browser/**/*
> +        - pkgs/by-name/vi/vimb-unwrapped/**/*
> +        - pkgs/by-name/w3/w3m/**/*
> +        - pkgs/desktops/lomiri/applications/morph-browser/**/*
> +        - pkgs/development/libraries/webkitgtk/**/*
> +        - pkgs/kde/gear/angelfish/**/*
> +        - pkgs/kde/gear/falkon/**/*
> +        - pkgs/kde/gear/konqueror/**/*

Not sure whether KDE actually makes sense here, because the sources seem to be managed in a single json file, which is updated all at once, e.g. #387835.

r-ryantm does not seem to be involved and I'm not sure about backports either. I can't find any backports for KDE related stuff to 24.11.
