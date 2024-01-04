From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Thu, 04 Jan 2024 16:09:57 +0000
Message-ID: <277642.rc1441954066@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1441954066
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -0,0 +1,96 @@
> [...]
> +            enable = true;
> +            device = "/dev/vda";
> +            forceInstall = true;
> +          };
> +
> +          documentation.enable = false;
> +
> +          networking.hostName = "deployed";

```suggestion
          # this will be asserted
          networking.hostName = "deployed";
```
