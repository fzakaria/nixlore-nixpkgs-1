From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixd: 1.2.3 -> 2.0.2
Date: Mon, 22 Apr 2024 14:41:12 +0000
Message-ID: <305285.c2069709623@nixpkgs.nixlore.dev>
In-Reply-To: <305285@nixpkgs.nixlore.dev>
References: <305285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305285#issuecomment-2069709623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with:

```
[106/107] Linking target nixd/nixd-attrset-eval
[107/107] Linking target nixd/nixd
buildPhase completed in 33 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase

ERROR: *:server test name does not match any test
```
