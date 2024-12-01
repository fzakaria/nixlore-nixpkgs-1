From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.hvplot
Date: Sun, 01 Dec 2024 18:30:40 +0000
Message-ID: <360786.c2510198975@nixpkgs.nixlore.dev>
In-Reply-To: <360786@nixpkgs.nixlore.dev>
References: <360786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360786#issuecomment-2510198975
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the log was truncated, or maybe I'm just unable to spot the error.

```
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-python3.12-hvplot-0.11.1.drv-0/ in /nix/store/qxzf79w5jrds6w2azd6xfqk6q8r3nv9y-python3.12-hvplot-0.11.1...
patching script interpreter paths in /nix/store/qxzf79w5jrds6w2azd6xfqk6q8r3nv9y-python3.12-hvplot-0.11.1
stripping (with command strip and flags -S) in  /nix/store/qxzf79w5jrds6w2azd6xfqk6q8r3nv9y-python3.12-hvplot-0.11.1/lib
checking for references to /private/tmp/nix-build-python3.12-hvplot-0.11.1.drv-0/ in /nix/store/a496vm8xfl9s6ixsa0y4z9gdrpwndj6a-python3.12-hvplot-0.11.1-dist...
patching script interpreter paths in /nix/store/a496vm8xfl9s6ixsa0y4z9gdrpwndj6a-python3.12-hvplot-0.11.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
```
