From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Sat, 28 Sep 2024 08:40:44 +0000
Message-ID: <344300.rc1779445480@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1777773018@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1777773018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1779445480
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +
> +If you have been running Immich using the Docker Compose setup as
> +recommended by upstream, you can follow this guide to migrate your
> +existing installation to NixOS.
> +
> +This guide is going to reference variables in its examples, so make
> +sure to either set those in your shell or replace them with the actual
> +values.

`.env` probably doesn't contain `TARGET_DIRECTORY`
