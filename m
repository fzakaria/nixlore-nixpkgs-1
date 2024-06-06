From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:12:16 +0000
Message-ID: <302681.rc1629636771@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.30198722d156@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.30198722d156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629636771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -44,6 +44,10 @@
>  
>  - `samba`' `services.samba.extraConfig` setting has been removed and converted to the freeform type option named [`services.samba.settings`](#opt-services.samba.settings) according to RFC42.
>  
> +- `samba`' The following options of the Samba module were renamed:
> +  - `enableWinbindd` -> [`winbindd.enable`](#opt-services.samba.winbindd.enable),
> +  - `enableNmbd` -> [`nmbd.enable`](#opt-services.samba.nmbd.enable).
> +

```suggestion
```
That's not note worthy for the changelog. People will be informed by the module system already
