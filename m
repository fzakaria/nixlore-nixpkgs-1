From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 25 Apr 2025 09:02:27 +0000
Message-ID: <379731.rc2059852585@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944585178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944585178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2059852585
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -14,14 +14,12 @@
> [...]
> -  openssh,
>    wrapGAppsHook3,
>    docbook-xsl-nons,
>    docbook_xml_dtd_43,
>    gnome,
>    useWrappedDaemon ? true,
>  }:
> -

Could this be due to running different nixfmt versions?

To run the pinned version you can `nix-shell --run treefmt`
