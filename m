From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Fri, 20 Oct 2023 01:31:04 +0000
Message-ID: <262137.rc1366336006@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1366336006
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -101,25 +101,48 @@ genericBuild
> [...]
>  ```bash
> +echo "$buildPhase"
> +# Or, if that is empty, for instance, if it is using a function:
>  type buildPhase
>  ```
>  then change it in a text editor, and paste it back to the terminal.
> 
> +Note that this method may have some inconsistencies in environment variables compared to a normal build within the sandbox.

```suggestion
Note that this method may have some inconsistencies in environment variables compared to a normal build within the [Nix build sandbox](https://nixos.org/manual/nix/unstable/language/derivations#builder-execution).
```

That anchor is not in a release of the Nix manual yet, but I'd rather have it in here than wait and stall this PR or skip over it and forget it later.
