From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Tue, 27 May 2025 06:52:10 +0000
Message-ID: <403417.c2911337876@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2911337876
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa 

> lgtm except `mainProgram`

Why do you value that entry? The app is named the same as the package, so the default works fine to allow

```fish
❯ nix run .#korrect -- --help
A kubectl version managing shim that invokes the correct kubectl version ☸

Usage: korrect [COMMAND]

Commands:
  completions  Generates shell completions
  setup        Installs the korrect-shim and creates the cache
  list         Lists the installed components
  help         Print this message or the help of the given subcommand(s)

Options:
  -h, --help     Print help
  -V, --version  Print version
```

What is the value to you to additionally hardcode the name of the main program again?
