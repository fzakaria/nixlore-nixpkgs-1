From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:15:47 +0000
Message-ID: <403591.rc2076963539@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.cbf5af8d7fa4@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.cbf5af8d7fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2076963539
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/README.md b/pkgs/desktops/gnome/extensions/README.md
> @@ -1,26 +1,31 @@
> [...]
> +3. Update `supported_versions` in `update-extensions.py`
> +4. Follow the [For everyday updates](#for-everyday-updates) section
> +
> +#### For GNOME updates,
> +
> +1. Follow the [To package the extensions for new GNOME version](#to-package-the-extensions-for-new-gnome-version) section if required
> +2. Update `major_versions` variable in `./update-extensions.py`
> +3. Run `update-extensions.py --skip-fetch`, and update `extensionRenames.nix` accordingly

Unclear: Does _accordingly_ refer to the comment `update-extensions.py`?
