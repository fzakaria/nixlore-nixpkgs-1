From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Fri, 16 Aug 2024 17:27:37 +0000
Message-ID: <335099.rc1720120187@nixpkgs.nixlore.dev>
In-Reply-To: <335099.rc1720093354@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev> <335099.rc1720093354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720120187
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -34,13 +36,13 @@
>    withTarget ? "editor",
>    withTouch ? true,
>    withUdev ? true,
> +  withWayland ? true,

> What? The purpose of the PR is changing this to "true"!

No. The purpose of PR is adding Wayland support. Which is different from making Wayland mandatory for X11 users. The historical default option is X11. X11 users don't need Wayland. Etc.

See: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720073028

Update: I'm no longer disputing this.
