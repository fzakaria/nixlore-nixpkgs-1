From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Thu, 11 Jul 2024 08:20:22 +0000
Message-ID: <325673.c2222322734@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2222322734
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want, you can use [that project](https://github.com/drupol/wip-services-flake-llm) to get everything (ollama, open-webui, searxng, tika) setup with one single command: `nix run git+https://github.com/drupol/wip-services-flake-llm`. I share that project with some of my colleagues already.

If you want to tweak some env. variables, just clone the project and edit them in the file `flake.nix`, then run again `nix run .` inside the repository directory.
