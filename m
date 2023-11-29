From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:28:39 +0000
Message-ID: <270967.rc1409557954@nixpkgs.nixlore.dev>
In-Reply-To: <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409557954
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -267,172 +263,448 @@
> [...]
> +
> +- `blender-with-packages` has been deprecated in favor of
> +  `blender.withPackages`, for example `blender.withPackages (ps: [ps.bpycv])`.
> +  It behaves similarly to `python3.withPackages`.
> +
> +- Setting `nixpkgs.config` options while providing an external `pkgs` instance
> +  will now raise an error instead of silently ignoring the options. NixOS
> +  modules no longer set `nixpkgs.config` to accomodate this. This specifically

```suggestion
  modules no longer set `nixpkgs.config` to accommodate this. This specifically
```
