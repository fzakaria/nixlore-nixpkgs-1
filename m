From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: clarify what enableStrictShellChecks checks
Date: Fri, 25 Apr 2025 01:40:05 +0000
Message-ID: <401460.rc2059440443@nixpkgs.nixlore.dev>
In-Reply-To: <401460.patch.02555cd0bd66@nixpkgs.nixlore.dev>
References: <401460@nixpkgs.nixlore.dev> <401460.patch.02555cd0bd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401460#discussion_r2059440443
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -398,8 +398,21 @@ rec {
> [...]
> +            `script`, `reload`, `preStart`, `postStart`, `preStop` and
> +            `postStop` options for `systemd` services. This does not affect
> +            command lines passed directly to `ExecStart`, `ExecReload`,
> +            `ExecStartPre`, `ExecStartPost`, `ExecStop` or `ExecStopPost`.
> +          '';
> +          # The default gets set in systemd-lib.nix because we don't have
> +          # access to
>            # the full NixOS config here.

```suggestion
          # access to the full NixOS config here.
```
