From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:09:47 +0000
Message-ID: <302681.rc1629627788@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.30198722d156@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.30198722d156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629627788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -42,6 +42,8 @@
>    for `stateVersion` ≥ 24.11. (It was previously using SQLite for structured
>    data and the filesystem for blobs).
>  
> +- `samba`' `services.samba.extraConfig` setting has been removed and converted to the freeform type option named [`services.samba.settings`](#opt-services.samba.settings) according to RFC42.

```suggestion
- The `services.samba.extraConfig` setting has been removed and converted to the freeform type option named [`services.samba.settings`](#opt-services.samba.settings) according to RFC42.
```
