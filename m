From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Mon, 30 Oct 2023 21:44:33 +0000
Message-ID: <264292.rc1376834483@nixpkgs.nixlore.dev>
In-Reply-To: <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1376834483
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -488,6 +488,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>    If you use this feature, updates to CoreDNS may require updating `vendorHash` by following these steps again.
>  
> +- `blender-with-packages` has been removed in favor of `blender.withPackages`. It can be used as `blender.withPackages(ps: [ps.bpycv])`, similar to `python3.withPackages`.

```suggestion
- `blender-with-packages` has been removed in favor of `blender.withPackages`. It can be used as `blender.withPackages (ps: [ps.bpycv])`, similar to `python3.withPackages`.
```
