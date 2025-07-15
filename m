From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Tue, 15 Jul 2025 18:44:16 +0000
Message-ID: <416720.rc2208346511@nixpkgs.nixlore.dev>
In-Reply-To: <416720@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2208346511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -73,6 +73,8 @@
>  
>  - The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.
>  
> +- [services.resolved](#opt-services.resolved.enable) has been updated, and its options moved into the `settings` option. More options have been exposed.

This is really vague and after reading it I don't feel like I know what changed.
