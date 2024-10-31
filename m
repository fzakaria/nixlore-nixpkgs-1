From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: enable cdio_paranoia.
Date: Thu, 31 Oct 2024 11:42:43 +0000
Message-ID: <342358.rc1824310919@nixpkgs.nixlore.dev>
In-Reply-To: <342358.patch.c2933f4ca4a2@nixpkgs.nixlore.dev>
References: <342358@nixpkgs.nixlore.dev> <342358.patch.c2933f4ca4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342358#discussion_r1824310919
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -2,7 +2,7 @@
>  # Darwin inputs
>  , AudioToolbox, AudioUnit
>  # Inputs
> -, curl, libmms, libnfs, liburing, samba
> +, libcdio, libcdio-paranoia, curl, libmms, libnfs, liburing, samba

Nit: Let's keep the local sort order intact.
```suggestion
, curl, libcdio, libcdio-paranoia, libmms, libnfs, liburing, samba
```
