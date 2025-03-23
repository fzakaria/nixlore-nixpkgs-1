From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grav: clean up PHP extensions
Date: Sun, 23 Mar 2025 22:19:00 +0000
Message-ID: <392347.rc2009272091@nixpkgs.nixlore.dev>
In-Reply-To: <392347.rc2009194102@nixpkgs.nixlore.dev>
References: <392347@nixpkgs.nixlore.dev> <392347.rc2009194102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392347#discussion_r2009272091
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
> @@ -111,6 +111,7 @@ in
>                exif
>                filter
>                gd
> +              intl

Awesome, that works just fine. I've updated the PR to do this now. Thanks for the help!
