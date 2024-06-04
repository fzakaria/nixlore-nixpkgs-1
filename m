From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 04 Jun 2024 23:44:08 +0000
Message-ID: <313420.rc1626752805@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1623454300@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1623454300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1626752805
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,34 +1,59 @@
> [...]
> +  xdotool ? null,
> +  dmenu ? null,
> +  x11Support ? !stdenv.isDarwin,
> +  dmenuSupport ? (x11Support || waylandSupport),
> +  waylandSupport ? false,
> +  wl-clipboard ? null,
> +  ydotool ? null,
> +  dmenu-wayland ? null,

Removed the unneeded nulls. This is done on a separate commit just for the review: If approved, it will be squashed.
