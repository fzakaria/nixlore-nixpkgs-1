From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: rework highlights section
Date: Sun, 18 May 2025 10:36:31 +0000
Message-ID: <408325.rc2094477487@nixpkgs.nixlore.dev>
In-Reply-To: <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
References: <408325@nixpkgs.nixlore.dev> <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408325#discussion_r2094477487
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -32,7 +32,10 @@
>  
>    Refer to the [GNOME release notes](https://release.gnome.org/48/) for more details.
>  
> -- The `intel` video driver for X.org (from the xf86-video-intel package, which was previously removed because it was non-functional) has been fixed and the driver has been re-introduced.
> +- [channels.nixos.org](https://channels.nixos.org) now supports the Lockable HTTP Tarball Protocol. This allows to use the channel `nixexprs.tar` as Nix Flake input, e.g.:

```suggestion
- [channels.nixos.org](https://channels.nixos.org) now supports the Lockable HTTP Tarball Protocol. This allows using the channel `nixexprs.tar` as a Nix Flake input, e.g.:
```

Slightly better imho
