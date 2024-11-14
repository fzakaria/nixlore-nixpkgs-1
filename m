From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Thu, 14 Nov 2024 16:41:55 +0000
Message-ID: <339533.rc1842566115@nixpkgs.nixlore.dev>
In-Reply-To: <339533.patch.b30f23ae5488@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.patch.b30f23ae5488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1842566115
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cato-client/package.nix b/pkgs/by-name/ca/cato-client/package.nix
> @@ -0,0 +1,67 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...

```suggestion
  lib,
```
