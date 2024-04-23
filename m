From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: towards uniform style
Date: Tue, 23 Apr 2024 14:23:44 +0000
Message-ID: <306235.rc1576356202@nixpkgs.nixlore.dev>
In-Reply-To: <306235.patch.e38abf28809c@nixpkgs.nixlore.dev>
References: <306235@nixpkgs.nixlore.dev> <306235.patch.e38abf28809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306235#discussion_r1576356202
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -584,54 +584,54 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> [...]
> +- `services.slskd` has been refactored to include more configuation options in
>    the free-form `services.slskd.settings` option, and some defaults (including listen ports)
>    have been changed to match the upstream defaults. Additionally, disk logging is now
>    disabled by default, and the log rotation timer has been removed.
>    The nginx virtualhost option is now of the `vhost-options` type.
>  
> -- The `btrbk` module now automatically selects and provides required compression
> +- `btrbk` module now automatically selects and provides required compression

```suggestion
- `services.btrbk` now automatically selects and provides required compression
```
