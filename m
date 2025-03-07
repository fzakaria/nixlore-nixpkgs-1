From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.12 -> 0.5.13
Date: Fri, 07 Mar 2025 22:35:06 +0000
Message-ID: <388065.c2707622110@nixpkgs.nixlore.dev>
In-Reply-To: <388065@nixpkgs.nixlore.dev>
References: <388065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388065#issuecomment-2707622110
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is required. The default tree wide is still 1.23 and ollama 0.5.13 wants 1.24.

```
ollama-0.5.13-go-modules> building '/nix/store/43d6fncyvh49zkgf9wd1lz7q7b6kr4lr-ollama-0.5.13-go-modules.drv'
ollama-0.5.13-go-modules> Sourcing auto-add-driver-runpath-hook
ollama-0.5.13-go-modules> Using autoAddDriverRunpath
ollama-0.5.13-go-modules> Sourcing fix-elf-files.sh
ollama-0.5.13-go-modules> Running phase: unpackPhase
ollama-0.5.13-go-modules> unpacking source archive /nix/store/13slvw5x5plprmajj1jbzwscnqg3m59d-source
ollama-0.5.13-go-modules> source root is source
ollama-0.5.13-go-modules> Running phase: patchPhase
ollama-0.5.13-go-modules> applying patch /nix/store/hl4wjpf51kz8wvz3akjgzz65bcgr8j1i-8340.patch
ollama-0.5.13-go-modules> patching file cmd/cmd.go
ollama-0.5.13-go-modules> Hunk #1 succeeded at 276 (offset 3 lines).
ollama-0.5.13-go-modules> Hunk #2 succeeded at 1211 (offset 6 lines).
ollama-0.5.13-go-modules> patching file cmd/cmd.go
ollama-0.5.13-go-modules> Hunk #1 succeeded at 241 (offset 2 lines).
ollama-0.5.13-go-modules> Hunk #2 succeeded at 265 (offset 3 lines).
ollama-0.5.13-go-modules> Hunk #3 succeeded at 1226 (offset 6 lines).
ollama-0.5.13-go-modules> patching file cmd/interactive.go
ollama-0.5.13-go-modules> Running phase: updateAutotoolsGnuConfigScriptsPhase
ollama-0.5.13-go-modules> Running phase: configurePhase
ollama-0.5.13-go-modules> Running phase: buildPhase
ollama-0.5.13-go-modules> go: go.mod requires go >= 1.24.0 (running go 1.23.6; GOTOOLCHAIN=local)
```
