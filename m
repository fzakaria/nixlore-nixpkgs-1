From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 17:45:20 +0000
Message-ID: <419604.c3020159054@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020159054
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting bun
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-419604-8]$ opencode 
> Bun is a fast JavaScript runtime, package manager, bundler, and test runner. (1.2.17+282dda62c)
> 
> Usage: bun <command> [...flags] [...args]
> 
> Commands:
>   run       ./my-script.ts       Execute a file with Bun
>             lint                 Run a package.json script
>   test                           Run unit tests with Bun
>   x         eslint               Execute a package binary (CLI), installing if needed (bunx)
>   repl                           Start a REPL session with Bun
>   exec                           Run a shell script directly with Bun
> 
>   install                        Install dependencies for a package.json (bun i)
>   add       @zarfjs/zarf         Add a dependency to package.json (bun a)
>   remove    babel-core           Remove a dependency from package.json (bun rm)
>   update    zod                  Update outdated dependencies
>   audit                          Check installed packages for vulnerabilities
>   outdated                       Display latest versions of outdated dependencies
>   link      [<package>]          Register or link a local npm package
>   unlink                         Unregister a local npm package
>   publish                        Publish a package to the npm registry
>   patch <pkg>                    Prepare a package for patching
>   pm <subcommand>                Additional package management utilities
>   info      tailwindcss          Display package metadata from the registry
> 
>   build     ./a.ts ./b.jsx       Bundle TypeScript & JavaScript into a single file
> 
>   init                           Start an empty Bun project from a built-in template
>   create    svelte               Create a new project from a template (bun c)
>   upgrade                        Upgrade to latest version of Bun.
>   <command> --help               Print help text for command.
> 
> Learn more about Bun:            https://bun.sh/docs
> Join our Discord community:      https://bun.sh/discord
> ```
I also ran `nixpkgs-review pr 419604` and everything works on my side. Though I'm on `aarch64-darwin`. Tomorrow I'm able to test on `x86_64-linux`.
```bash
~/.cac/nix/pr-419604-1 via  impure (review-shell)
[bsh] > opencode --help

█▀▀█ █▀▀█ █▀▀ █▀▀▄ █▀▀ █▀▀█ █▀▀▄ █▀▀
█░░█ █░░█ █▀▀ █░░█ █░░ █░░█ █░░█ █▀▀
▀▀▀▀ █▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀ ▀▀▀▀ ▀▀▀  ▀▀▀

Commands:
  opencode [project]         start opencode tui                        [default]
  opencode run [message..]   run opencode with a message
  opencode auth              manage credentials
  opencode upgrade [target]  upgrade opencode to the latest or a specific
                             version
  opencode serve             starts a headless opencode server
  opencode models            list all available models

Positionals:
  project  path to start opencode in                                    [string]

Options:
      --help        show help                                          [boolean]
  -v, --version     show version number                                [boolean]
      --print-logs  print logs to stderr                               [boolean]
```
