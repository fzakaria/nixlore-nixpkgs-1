From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Wed, 26 Jun 2024 17:07:13 +0000
Message-ID: <322521.rc1655248253@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1655248253
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1,109 +1,725 @@
> [...]
> +        # quite a few files carry this copyright notice:
> +        # > (c) Copyright 1995 FUJITSU LIMITED
> +        # > This is source code modified by FUJITSU LIMITED under the Joint
> +        # > Development Agreement for the CDE/Motif PST.
> +        # commit 5e7d589697755a70fb22d85c6a1ae82b39843e53 removes 2 files
> +        # with the same copyright notice and states:
> +        # > This is unpublished proprietary source code of FUJITSU LIMITED
> +        unfree

I just did a grep on the source we are pulling, and the only reference to `unpublished proprietary` I can find is in the Changelog. Maybe verify from what source you're checking.
