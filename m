From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Sat, 05 Oct 2024 00:53:00 +0000
Message-ID: <346059.rc1788436215@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1788436215
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -452,63 +457,66 @@
> [...]
> +- `services.mxisd` has been removed as both [mxisd](https://github.com/kamax-matrix/mxisd) and [ma1sd](https://github.com/ma1uta/ma1sd) are no longer maintained.
> +  Consequently, the package `ma1sd` has also been removed.
> +
> +- `mikutter` has been removed, as the package was broken and had no maintainers in nixpkgs.
>  
>  - `ffmpeg_5` has been removed. Please use the unversioned `ffmpeg`,
> -  pin a newer version, or if necessary pin `ffmpeg_4` for compatibility.
> +  pin a newer version, or pin `ffmpeg_4` for compatibility if necessary.

This release note was already rewritten on the current `staging-next` (and will change again in https://github.com/NixOS/nixpkgs/pull/346552).
