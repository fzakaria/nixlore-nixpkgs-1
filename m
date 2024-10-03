From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Thu, 03 Oct 2024 10:10:12 +0000
Message-ID: <344305.rc1785969575@nixpkgs.nixlore.dev>
In-Reply-To: <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev> <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#discussion_r1785969575
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64baserom/package.nix b/pkgs/by-name/sm/sm64baserom/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  requireFile,
> +  runCommand,
> +
> +  region ? "us",
> +  showRegionMessage ? true,
> +}:
> +# nixpkgs assumes that a file derivation is a setup script and tries to load it, so we have to put this in a directory

for anyone else surprised by this, it seems to be [this](https://github.com/Mic92/nixpkgs-review/issues/407) issue. or even just `nix-shell -p sm64baserom`. this seems like a reasonable workaround.
