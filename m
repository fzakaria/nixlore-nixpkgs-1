From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 14:44:26 +0000
Message-ID: <379731.rc1944853645@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944585178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944585178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1944853645
X-GitHub-Login: jtojnar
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

Weird, I use it and it does not reformat it for me. Neither in the gcr 4 expression.
