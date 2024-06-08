From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Sat, 08 Jun 2024 21:01:43 +0000
Message-ID: <317138.c2156182294@nixpkgs.nixlore.dev>
In-Reply-To: <317138@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#issuecomment-2156182294
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

veery weird
```
Rewriting #!/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3.11 to #!/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9
wrapping `/nix/store/r0dpr6j195ik8m5salfyzwiaanam6dlq-nixos-test-driver-1.1/bin/nixos-test-driver'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
## run mypy
test_driver/driver.py:109: error: No return value expected  [return-value]
Found 1 error in 1 file (checked 8 source files)
```

i tried switching to the normal nix implementation (i normally use lix), but it didn't change anything.

```sh
$ nix --version
nix (Nix) 2.18.2
```

I can't approve a pr I can't build, but i won't block it either.
I may try a few more things to get it to build, but I'm currently out of ideas.
