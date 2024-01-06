From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 10:30:59 +0000
Message-ID: <278995.rc1443686650@nixpkgs.nixlore.dev>
In-Reply-To: <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
References: <278995@nixpkgs.nixlore.dev> <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278995#discussion_r1443686650
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    pango
> +    gtk3
> +    wrapGAppsHook
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    eduvpn-common
> +    pycodestyle pytest

newline, pycodestyle is not needed for this package (only when you want to lint manually)
