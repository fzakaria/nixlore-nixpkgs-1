From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Fri, 23 Aug 2024 13:44:00 +0000
Message-ID: <336097.rc1729004286@nixpkgs.nixlore.dev>
In-Reply-To: <336097.rc1725363964@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.rc1725363964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1729004286
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu b/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
> @@ -0,0 +1,134 @@
> +cd $env.FILE_PWD

```
#!/usr/bin/env nix-shell
#!nix-shell -i nu -p nushell
```
