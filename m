From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:36:05 +0000
Message-ID: <404903.r2822022409@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#pullrequestreview-2822022409
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good job and welcome to nixpkgs! :tada:

Please squash the commits to:
- maintainers: add grosheth
- gysmo: init at 0.2.0 (also, the PR title should be in the lower case)

Remove `rec` and `with lib;` was encouraged but not required.

---

Likely `aarch64-darwin` was not supported:

```log
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
# gysmo/src/pkg
src/pkg/sysinfo.go:171:20: undefined: syscall.Utsname
src/pkg/sysinfo.go:172:20: undefined: syscall.Uname
```
