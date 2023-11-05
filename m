From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: init at 0.0.1
Date: Sun, 05 Nov 2023 21:26:49 +0000
Message-ID: <265685.rc1382651850@nixpkgs.nixlore.dev>
In-Reply-To: <265685.patch.466e5b6f3069@nixpkgs.nixlore.dev>
References: <265685@nixpkgs.nixlore.dev> <265685.patch.466e5b6f3069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265685#discussion_r1382651850
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
> @@ -0,0 +1,55 @@
> +#!/usr/bin/env bash
> +
> +set -euo pipefail
> +

```suggestion
```

I think these are redundant with writeShellApplication but it doesn't hurt I guess. I'll leave this open for a day or so so that others can chime in but I think this is gtg.

Perhaps we should even have this in the path by default when the nixos-firewall is enabled.
