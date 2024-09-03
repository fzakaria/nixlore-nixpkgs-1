From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Tue, 03 Sep 2024 21:26:45 +0000
Message-ID: <336183.rc1742710022@nixpkgs.nixlore.dev>
In-Reply-To: <336183@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#discussion_r1742710022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securitywrap/package.nix b/pkgs/by-name/se/securitywrap/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-wcTTojuOPBwgltu0XeHLzRdWXzdTxBEfNp3sEDivDI0=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    mainProgram = "securitywrap";
> +    description = "A simple helper program for wrappers that need to run a program as a specific user and/or group";

```suggestion
    description = "Simple helper program for wrappers that need to run a program as a specific user and/or group";
```
