From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chawan: 0-unstable-2024-03-01 -> 0-unstable-2024-07-14; set updateScript
Date: Mon, 15 Jul 2024 21:08:35 +0000
Message-ID: <327421.rc1678397661@nixpkgs.nixlore.dev>
In-Reply-To: <327421.patch.db10106dbc08@nixpkgs.nixlore.dev>
References: <327421@nixpkgs.nixlore.dev> <327421.patch.db10106dbc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327421#discussion_r1678397661
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/mancha-augment-path.diff b/pkgs/by-name/ch/chawan/mancha-augment-path.diff
> @@ -2,14 +2,14 @@ Add the -m option to man's command line to augment the list of paths
>  searched by man. The string "OUT" must be substituted with chawan's $out
>  path after patching.

You can remove this
```suggestion
searched by man.
```
