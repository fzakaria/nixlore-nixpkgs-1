From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Sep 2024 18:53:46 +0000
Message-ID: <341421.rc1763740976@nixpkgs.nixlore.dev>
In-Reply-To: <341421.rc1762886794@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.rc1762886794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1763740976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,34 @@
> +#!/bin/bash

Ah, ok. I only read that the shebang would be "replaced", so I thought it needed to be there. Removed!
