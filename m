From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Wed, 12 Feb 2025 14:55:00 +0000
Message-ID: <379750.rc1952815958@nixpkgs.nixlore.dev>
In-Reply-To: <379750@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1952815958
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/manpages/nixos-generate-config.8 b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
> @@ -70,6 +71,10 @@ Overwrite
>  .Pa /etc/nixos/configuration.nix
>  if it already exists.

```suggestion
.Pa /etc/nixos/configuration.nix
(and
.Pa /etc/nixos/flake.nix
if
.Bd -literal 
--flake
.Ed
is passed) if already present.
```

I don't know groff well but this seems like the right syntax?
