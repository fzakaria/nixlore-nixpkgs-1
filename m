From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: clarify what enableStrictShellChecks checks
Date: Fri, 25 Apr 2025 01:39:10 +0000
Message-ID: <401460.rc2059439952@nixpkgs.nixlore.dev>
In-Reply-To: <401460.patch.02555cd0bd66@nixpkgs.nixlore.dev>
References: <401460@nixpkgs.nixlore.dev> <401460.patch.02555cd0bd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401460#discussion_r2059439952
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -226,7 +226,32 @@ in
> [...]
> +        It therefore also does not affect `systemd` units that are coming from
> +        packages and that are not defined through the NixOS config. This option
> +        is disabled by default, and although some services have already been
> +        fixed, it is still likely that you will encounter build failures when
> +        enabling this.
> +
> +        We encourage people to enable this option when they are willing and
> +        able to submit fixes for potential build failures to `nixpkgs`. The

```suggestion
        able to submit fixes for potential build failures to Nixpkgs. The
```
Nixpkgs is a proper noun.
