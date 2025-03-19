From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Wed, 19 Mar 2025 13:37:19 +0000
Message-ID: <390984.rc2003351208@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2003351208
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
> @@ -170,3 +172,9 @@
>    ];
>    zero = { };
>  }
> +# NOTE: There will be no need for this conditional once beets is updated.
> +// lib.optionalAttrs (lib.versionAtLeast version "2.2.0-unstable-2025-03-12") {

oh cool I didn't know about `versionAtLeast`! So much cleaner/nicer!
