From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Fri, 04 Oct 2024 11:43:45 +0000
Message-ID: <346059.rc1787592871@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1787592871
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -452,63 +457,66 @@
> [...]
> +- `system.build.brightboxImage` has been removed as it no longer built and has not seen any maintenance in over 7 years (excluding tree-wide changes).
>  
> -- The `services.syncplay` module now exposes all currently available command-line arguments for `syncplay-server` as options, as well as a `useACMEHost` option for easy TLS setup.
> +- `services.syncplay` now exposes all currently available command-line arguments for `syncplay-server` as options, as well as a `useACMEHost` option for easy TLS setup.
>    The systemd service now uses `DynamicUser`/`StateDirectory` and the `user` and `group` options have been deprecated.
>  
> -- The `openlens` package got removed, suggested replacement `lens-desktop`
> +- `openlens` was removed. It is recommended to use `lens-desktop` instead

```suggestion
- `openlens` was removed. It is recommended to use `lens-desktop` instead.
```
