From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 22:20:49 +0000
Message-ID: <298665.rc1615338282@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615338282
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -36,6 +36,82 @@ passthru.tests.pkg-config = testers.hasPkgConfigModules {
> [...]
> +  ```nix
> +  {
> +    "https://nix\\.dev/manual/nix/[a-z0-9.-]*" = "${nix.doc}/share/doc/nix/manual";
> +    "https://nixos\\.org/manual/nix/(un)?stable" = "${emptyDirectory}/placeholder-to-disallow-old-nix-docs-urls";
> +  }
> +  ```
> +
> +  Store path in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.

```suggestion
  Store paths in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.
```
