From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Wed, 10 Jan 2024 08:39:36 +0000
Message-ID: <277647.rc1447047840@nixpkgs.nixlore.dev>
In-Reply-To: <277647.patch.db0c2f5db4ba@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.patch.db0c2f5db4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1447047840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -34,38 +42,57 @@ let
> [...]
> +    requests
>      w3lib
> -    ipython
> +    yt-dlp
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--prefix USE_NODE : True" # used through dependencies, not needed explicitly

Not
```suggestion
    "--set USE_NODE True" # used through dependencies, not needed explicitly
```
?
