From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 13:31:52 +0000
Message-ID: <327102.rc1677136419@nixpkgs.nixlore.dev>
In-Reply-To: <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
References: <327102@nixpkgs.nixlore.dev> <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327102#discussion_r1677136419
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -4,8 +4,9 @@
>    stdenv,
>    makeWrapper,
>    gitUpdater,
> -  python311Packages,
> +  python3Packages,

```suggestion
  python3Packages,
  python311Packages ? null, # Ignored. Kept for compatibility with the release
```
