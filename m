From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: Deduplicate docs
Date: Mon, 11 Mar 2024 15:00:31 +0000
Message-ID: <294944.rc1519871873@nixpkgs.nixlore.dev>
In-Reply-To: <294944.patch.e99021ff754a@nixpkgs.nixlore.dev>
References: <294944@nixpkgs.nixlore.dev> <294944.patch.e99021ff754a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294944#discussion_r1519871873
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -665,8 +623,8 @@ rec {
>        '');
>  
>  
> -  # Write the references (i.e. the runtime dependencies in the Nix store) of `path` to a file.
> -
> +  # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
> +  # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeReferencesToFile
>    writeReferencesToFile = path: runCommand "runtime-deps"

How is this going to reflect on https://github.com/NixOS/nix/pull/9054?
