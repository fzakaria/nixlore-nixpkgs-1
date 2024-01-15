From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Mon, 15 Jan 2024 19:24:20 +0000
Message-ID: <281184.c1892675234@nixpkgs.nixlore.dev>
In-Reply-To: <281184@nixpkgs.nixlore.dev>
References: <281184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281184#issuecomment-1892675234
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on `x86_64-linux`.
```
OK
/build/source
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for poetry-1.7.1-py3-none-any.whl
  - fastjsonschema not installed
  - platformdirs<4.0.0,>=3.0.0 not satisfied by version 4.0.0
```
