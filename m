From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Sep 2024 09:45:13 +0000
Message-ID: <341421.rc1762886794@nixpkgs.nixlore.dev>
In-Reply-To: <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1762886794
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,34 @@
> +#!/bin/bash

This can go I'd say.

`writeShellApplication` already adds a shebang on its own and this one doesn't exist on NixOS, so there's no point in keeping it, even for testing purposes.
