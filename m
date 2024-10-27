From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.wrapFish: document with doc-comments
Date: Sun, 27 Oct 2024 19:38:55 +0000
Message-ID: <351645.rc1818167442@nixpkgs.nixlore.dev>
In-Reply-To: <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
References: <351645@nixpkgs.nixlore.dev> <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351645#discussion_r1818167442
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -1,52 +1,109 @@
> [...]
> +    configuration snippets and functions sourced from the given paths.
> +    This provides a convenient way to test Fish plugins and scripts
> +    without having to alter the environment.
>  
> -  shellAliasesFishConfig = writeTextFile {
> -    name = "wrapfish.aliases.fish";
> -    destination = "/share/fish/vendor_conf.d/aliases.fish";
> +    # Example

I think fenced-divs as shown in the /docs/readme.md  would look very nice and are used by convention 

Like this:

:::{.example}

Example block

:::
