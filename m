From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: move note on configuring Nixpkgs in NixOS to the NixOS manual
Date: Wed, 17 Apr 2024 12:01:41 +0000
Message-ID: <304307.rc1568729364@nixpkgs.nixlore.dev>
In-Reply-To: <304307.patch.fda53990d6a9@nixpkgs.nixlore.dev>
References: <304307@nixpkgs.nixlore.dev> <304307.patch.fda53990d6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304307#discussion_r1568729364
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -1,11 +1,23 @@
>  # Customising Packages {#sec-customising-packages}
>  
> -Some packages in Nixpkgs have options to enable or disable optional
> -functionality or change other aspects of the package.
> +The Nixpkgs configuration for a NixOS system is set by the {option}`nixpkgs.config` option.
> +
> +:::{.example}
> +# Globally allow unfree packages

Since this is now an example and is a self-contained "block", might also be a good idea to move that sentence ("However, this does not allow unfree software...") here after a slight adjustment to make it more understandable.
