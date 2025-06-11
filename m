From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates (take 2)
Date: Wed, 11 Jun 2025 13:17:33 +0000
Message-ID: <404408.rc2140112981@nixpkgs.nixlore.dev>
In-Reply-To: <404408.patch.a01f07ff746d@nixpkgs.nixlore.dev>
References: <404408@nixpkgs.nixlore.dev> <404408.patch.a01f07ff746d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404408#discussion_r2140112981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -28,5 +28,38 @@
> [...]
> +        - pkgs/by-name/mu/mullvad-browser/**/*
> +        - pkgs/by-name/op/opera/**/*
> +        - pkgs/by-name/to/tor-browser/**/*
> +        - pkgs/by-name/vi/vimb-unwrapped/**/*
> +        - pkgs/by-name/w3/w3m/**/*
> +        - pkgs/desktops/lomiri/applications/morph-browser/**/*
> +        - pkgs/development/libraries/webkitgtk/**/*
> +        - pkgs/kde/gear/angelfish/**/*

The browser itself isn't security critical, qtwebengine is.
The same is true for others.
