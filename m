From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: support ignoreSingleFileOutputs (resumed)
Date: Tue, 03 Dec 2024 04:08:17 +0000
Message-ID: <353752.rc1867006225@nixpkgs.nixlore.dev>
In-Reply-To: <353752.patch.70038f0e4d5c@nixpkgs.nixlore.dev>
References: <353752@nixpkgs.nixlore.dev> <353752.patch.70038f0e4d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353752#discussion_r1867006225
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -23,6 +23,9 @@ lib.makeOverridable
>  , # Whether to ignore collisions or abort.
>    ignoreCollisions ? false
>  
> +  # Whether to outputs that is a single file instead of a directory.

```suggestion
  # Whether to ignore outputs that are a single file instead of a directory.
```
