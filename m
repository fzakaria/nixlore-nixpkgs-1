From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 20:09:48 +0000
Message-ID: <356468.rc1850917817@nixpkgs.nixlore.dev>
In-Reply-To: <356468.patch.a8b2af2a1201@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.patch.a8b2af2a1201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850917817
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
> @@ -96,4 +128,10 @@ And use `nixos-rebuild-ng` instead of `nixos-rebuild`.
> [...]
>  - [ ] `nix` build/bootstrap
> -- [ ] Reduce build closure
> +- [ ] Generate tab completion via [`shtab`](https://docs.iterative.ai/shtab/)
> +- [x] Reduce build closure
> +
> +## TODON'T
> +
> +- Reimplement `system-run` logic (will be moved to the new

```suggestion
- Reimplement `systemd-run` logic (will be moved to the new
```
