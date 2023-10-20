From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Fri, 20 Oct 2023 01:23:13 +0000
Message-ID: <262137.rc1366330294@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1366330294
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

I recommend using a highlighted note block here. This has two advantages:
1. It makes the whole thing easier to scan for what one wants (plain text, examples), may want (note), or should have to (warning) know.
1. You save readers the cognitive overhead of filtering out grammatical devices like "note that" which carries no factual information but still has to go through language processing.
