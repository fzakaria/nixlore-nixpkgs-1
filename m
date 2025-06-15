From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: require to specify the purpose of the patch
Date: Sun, 15 Jun 2025 08:23:12 +0000
Message-ID: <416157.rc2147489639@nixpkgs.nixlore.dev>
In-Reply-To: <416157.rc2147013100@nixpkgs.nixlore.dev>
References: <416157@nixpkgs.nixlore.dev> <416157.rc2147013100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416157#discussion_r2147489639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -521,6 +521,9 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
>  >
>  > See [Versioning](#versioning) for details on package versioning.
>  
> +No matter which method you take to include the patch, you _must_ state the purpose of the patch clearly, either by adding a comment above it, or by setting the filename of the patch.
> +A good explanation _should_ state what the fix addresses and, if not self-explanatory, how it resolves the issue. For example, "fix gcc14 build by adding missing includes".

Now you have plenty of options to choose from @Aleksanaa. One thing is clear though: We all agree with the intent of what you're adding here :)
