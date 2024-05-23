From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.filesystem to doc-comment format
Date: Thu, 23 May 2024 06:47:14 +0000
Message-ID: <312222.rc1611094680@nixpkgs.nixlore.dev>
In-Reply-To: <312222.patch.48f3fb869a05@nixpkgs.nixlore.dev>
References: <312222@nixpkgs.nixlore.dev> <312222.patch.48f3fb869a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312222#discussion_r1611094680
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -223,40 +306,57 @@ in
> [...]
> +    : directory
> +
> +      : The directory to read package files from
> +
> +        Type: `Path`
> +
> +    : `...`
> +      : Additional attributes are ignored

```suggestion
    Structured function argument

    : Attribute set containing the following attributes. 
      Additional attributes are ignored.

      `callPackage`

      : `pkgs.callPackage`

        Type: `Path -> AttrSet -> a`

      `directory`

      : The directory to read package files from

        Type: `Path`
```
