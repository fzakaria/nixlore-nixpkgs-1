From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Fri, 14 Feb 2025 14:16:22 +0000
Message-ID: <368598.rc1956216919@nixpkgs.nixlore.dev>
In-Reply-To: <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev> <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#discussion_r1956216919
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
> @@ -6,7 +6,12 @@
>  import requests
>  import sys
>  
> +# Enter a GitHub token here to avoid rate limits - use an unprivileged token just in
> +# case you accidentally commit it ;). TODO make this a parameter.
> +GITHUB_TOKEN = None

You could also read `GITHUB_TOKEN` from the environment, like nixpkgs-review does
