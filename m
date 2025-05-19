From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Mon, 19 May 2025 13:27:50 +0000
Message-ID: <408666.c2891038145@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2891038145
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix build github:arunoruto/flake#copilot-language-server-fhs -L --accept-flake-config` should work now since I enabled packages for the four most common system types. It should also use the unstable branch of nixpkgs for those packages.
It still builds the `copilot-language-server` under Linux just fine, so no change in that regard.

```sh
nix-repl> packages.aarch64-darwin.copilot-language-server-fhs
«derivation /nix/store/3yg5722n66wf6n2n25fxvz50sis8pzr0-copilot-language-server.drv»
```
