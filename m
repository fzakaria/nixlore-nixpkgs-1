From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/release-notes: migration note for stalwart-mail user
Date: Mon, 10 Jun 2024 15:16:29 +0000
Message-ID: <317239.rc1633429267@nixpkgs.nixlore.dev>
In-Reply-To: <317239.patch.e23df553b06b@nixpkgs.nixlore.dev>
References: <317239@nixpkgs.nixlore.dev> <317239.patch.e23df553b06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317239#discussion_r1633429267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -26,6 +26,13 @@
>    before changing the package to `pkgs.stalwart-mail` in
>    [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
>  
> +- The `stalwart-mail` service now runs under the `stalwart-mail` system user
> +  instead of a dynamically created via `DynamicUser`, to avoid automatic

I think we are missing a one after created
