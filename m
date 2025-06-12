From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: require to specify the purpose of the patch
Date: Thu, 12 Jun 2025 15:49:09 +0000
Message-ID: <416157.rc2143109131@nixpkgs.nixlore.dev>
In-Reply-To: <416157.patch.5c50f0987172@nixpkgs.nixlore.dev>
References: <416157@nixpkgs.nixlore.dev> <416157.patch.5c50f0987172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416157#discussion_r2143109131
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -521,6 +521,9 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
>  >
>  > See [Versioning](#versioning) for details on package versioning.
>  
> +No matter which method you take to include the patch, you _must_ state the purpose of the patch clearly, either by adding a comment above it, or by setting the filename of the patch.
> +A good explanation _should_ at least include "what did it fix" and "how did it fix", for example "fix gcc14 build by adding missing includes". However, if the fix is directly reflected in the code and requires no further explanation, the "how" part _shall_ be omitted.

the last sentences kinda contradicts the previous two, tldr: "please explain except when it is self-explanatory". I would remove it or rephrase the previous one to make the "how" optional
