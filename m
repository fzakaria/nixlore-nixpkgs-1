From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.wrapFish: document with doc-comments
Date: Sun, 27 Oct 2024 19:36:41 +0000
Message-ID: <351645.rc1818167128@nixpkgs.nixlore.dev>
In-Reply-To: <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
References: <351645@nixpkgs.nixlore.dev> <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351645#discussion_r1818167128
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -1,52 +1,109 @@
> [...]
> +    }
> +    ```
> +
> +    # Type
> +
> +    ```pseudocode
> +    wrapFish :: {
> +      completionDirs :: [Path] ? [ ],

I would remove the default value from the Type. But leave the '?' to indicate that the presence of the Argument is optional.
