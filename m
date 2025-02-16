From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Sun, 16 Feb 2025 12:32:11 +0000
Message-ID: <375229.c2661411176@nixpkgs.nixlore.dev>
In-Reply-To: <375229@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#issuecomment-2661411176
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building no longer works for me:
```
Successfully built boxflat-1.27.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for boxflat-1.27.1-py3-none-any.whl
  - evdev==1.7.1 not satisfied by version 1.9.0
```
