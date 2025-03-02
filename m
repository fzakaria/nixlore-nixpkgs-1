From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikit: init at 4.4-unstable-2022-10-17
Date: Sun, 02 Mar 2025 11:23:42 +0000
Message-ID: <359439.rc1976603255@nixpkgs.nixlore.dev>
In-Reply-To: <359439.patch.a66f6b266547@nixpkgs.nixlore.dev>
References: <359439@nixpkgs.nixlore.dev> <359439.patch.a66f6b266547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359439#discussion_r1976603255
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikit/package.nix b/pkgs/by-name/wi/wikit/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    installManPage ${finalAttrs.src}/data/wikit.1
> +  '';
> +
> +  meta = {
> +    description = "Wikit gives Wikipedia summaries from the terminal";

```suggestion
    description = "Command line program for getting Wikipedia summaries";
```
description must not repeat the package name.
