From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: mention manpage for serviceOverrides option
Date: Sat, 20 Jan 2024 03:56:56 +0000
Message-ID: <277514.rc1460178704@nixpkgs.nixlore.dev>
In-Reply-To: <277514.patch.79e8fb92b8db@nixpkgs.nixlore.dev>
References: <277514@nixpkgs.nixlore.dev> <277514.patch.79e8fb92b8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277514#discussion_r1460178704
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -153,6 +153,7 @@ with lib;
>      type = types.attrs;
>      description = lib.mdDoc ''
>        Modify the systemd service. Can be used to, e.g., adjust the sandboxing options.
> +      Check out `man systemd.exec` for more options.

```suggestion
      Check out {manpage}`systemd.exec(5)` for more options.
```
