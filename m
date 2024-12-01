From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sun, 01 Dec 2024 09:45:57 +0000
Message-ID: <359898.rc1864802829@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1862791811@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1862791811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864802829
X-GitHub-Login: nicoonoclaste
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

Done, the warning box is now clearly separated from the example:
![image](https://github.com/user-attachments/assets/47f9be63-9734-493d-a8b6-52f635860d55)
