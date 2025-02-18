From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add --flake option
Date: Tue, 18 Feb 2025 07:52:23 +0000
Message-ID: <383033.rc1959227024@nixpkgs.nixlore.dev>
In-Reply-To: <383033.patch.1606ea91b440@nixpkgs.nixlore.dev>
References: <383033@nixpkgs.nixlore.dev> <383033.patch.1606ea91b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383033#discussion_r1959227024
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/manpages/nixos-generate-config.8 b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
> @@ -68,7 +69,17 @@ instead of
> [...]
> +.Bd -literal
> +--flake
> +.Ed
> +is passed) if already present.
> +.
> +.It Fl -flake
> +Also generate
> +.Pa /etc/nixos/flake.nix

```suggestion
.Pa /etc/nixos/flake.nix Ns
\&.
```
