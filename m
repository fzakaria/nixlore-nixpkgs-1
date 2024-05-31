From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/release-notes: highlight desktop environment updates
Date: Fri, 31 May 2024 21:30:12 +0000
Message-ID: <316026.rc1622966424@nixpkgs.nixlore.dev>
In-Reply-To: <316026.patch.8c58b058810a@nixpkgs.nixlore.dev>
References: <316026@nixpkgs.nixlore.dev> <316026.patch.8c58b058810a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316026#discussion_r1622966424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -42,8 +42,14 @@ In addition to numerous new and upgraded packages, this release has the followin
>    }
>    ```
>  
> +- Cinnamon has been updated to 6.0. Please be aware that the [Wayland session](https://blog.linuxmint.com/?p=4591) is still experimental in this release and could potentially [affect Xorg sessions](https://blog.linuxmint.com/?p=4639). We suggest a reboot when switching between sessions.
> +
> +- GNOME has been updated to 46 "Kathmandu", which introduces an enhanced Files app, support for OneDrive in Online Accounts, and more changes. Refer to the [release notes](https://release.gnome.org/46/) for more details.

This sounds to me like the Files app is new but in fact it is just minor improvements of the existing app. See also the [release note entry](https://github.com/NixOS/nixpkgs/commit/86cc033bf9a44225c8caadb2e2ec6f02feee02eb) we added in the GNOME 46 PR (not sure why it disappeared).
