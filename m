From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sat, 30 Nov 2024 10:06:29 +0000
Message-ID: <359898.rc1864196060@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1862791811@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1862791811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864196060
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,52 +306,65 @@ in
> [...]
> +    :::{.note}
> +    `awoo.nix` can get `owo` (as an attrset) in input, but not `uwu` directly.
> +    :::
> +    :::{.warning}
> +    As of now, `lib.packagesFromDirectoryRecursive` cannot create nested scopes for sub-directories.
> +
> +    In this example, a file `owo/bonk.nix` cannot expect `uwu` (from the same sub-directory) as a direct parameter.
> +    :::

Its not nested, is it?
