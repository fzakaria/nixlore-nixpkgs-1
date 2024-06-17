From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.curl-cffi on `aarch64-darwin`
Date: Mon, 17 Jun 2024 07:08:53 +0000
Message-ID: <320196.c2172462412@nixpkgs.nixlore.dev>
In-Reply-To: <320196@nixpkgs.nixlore.dev>
References: <320196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320196#issuecomment-2172462412
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl-cffi` on `aarch64-darwin` fails on `pythonImportsCheckPhase` now:

```sh
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: curl_cffi
/nix/store/a4bjry25m308iixlp67kkwxawfd3cg9h-python-imports-check-hook.sh/nix-support/setup-hook: line 10: 63159 Killed: 9               /nix/store/327bf08j5>
```
