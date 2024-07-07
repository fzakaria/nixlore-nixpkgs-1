From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: document toplevel argument restrictions
Date: Sun, 07 Jul 2024 23:28:02 +0000
Message-ID: <325262.rc1667789690@nixpkgs.nixlore.dev>
In-Reply-To: <325262.patch.7d3eb1763319@nixpkgs.nixlore.dev>
References: <325262@nixpkgs.nixlore.dev> <325262.patch.7d3eb1763319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325262#discussion_r1667789690
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -76,6 +76,17 @@ and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-p
>  }
>  ```
>  
> +### Toplevel argument restrictions
> +The list of toplevel arguments should be restricted to packages defined in the

Well, technically nothing hinders someone of creating a package with the exact same name of a Boolean flag.

What about with-shell?
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/misc/with-shell/default.nix
