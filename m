From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: improve wording of macOS version warning
Date: Wed, 04 Sep 2024 17:25:23 +0000
Message-ID: <339587.rc1744172004@nixpkgs.nixlore.dev>
In-Reply-To: <339587.patch.1ac50842b28e@nixpkgs.nixlore.dev>
References: <339587@nixpkgs.nixlore.dev> <339587.patch.1ac50842b28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339587#discussion_r1744172004
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -4,10 +4,10 @@
> [...]
>  ## Highlights {#sec-release-24.11-highlights}
>  
> -- **This will be the latest version of Nixpkgs to support macOS 10.12 (Sierra).**
> +- **This will be the last release of Nixpkgs to support macOS 10.12 (Sierra) to 10.15 (Catalina).**
>    Starting with release 25.05, the minimum supported version will be macOS 11 (Big Sur).
> -  From that point on, packages may or may not work on older releases of macOS.
> -  Users on old macOS versions should consider upgrading to a supported OS release (potentially using [OpenCore Legacy Patcher](https://dortania.github.io/OpenCore-Legacy-Patcher/) for old hardware) or installing NixOS.
> +  From that point on, packages may or may not work on older versions of macOS.

```suggestion
  From that point on, we will provide no guarantees that packages will work on older versions of macOS.
```
