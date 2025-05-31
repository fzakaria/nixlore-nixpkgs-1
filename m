From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 20:58:01 +0000
Message-ID: <379731.rc2118247643@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.940f85fe3e41@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.940f85fe3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118247643
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -16,15 +16,12 @@
> [...]
>    wrapGAppsNoGuiHook,
>    docbook-xsl-nons,
>    docbook_xml_dtd_43,
>    gnome,
> -  writeText,
>    useWrappedDaemon ? true,
>  }:
> -

Is this whitespace change intentional?
