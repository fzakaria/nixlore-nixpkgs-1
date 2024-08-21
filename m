From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:10:59 +0000
Message-ID: <336097.rc1725363964@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725363964
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu b/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
> @@ -0,0 +1,134 @@
> +cd $env.FILE_PWD

It is possible to add a nix-shell shebang?

I think it's this (needs testing)
```suggestion
#!/usr/bin/env nix-shell
#! nix-shell -i nushell -p nushell

cd $env.FILE_PWD
```
