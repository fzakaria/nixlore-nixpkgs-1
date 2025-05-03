From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: fix `checkPhase` with `sandbox=relaxed` on Darwin
Date: Sat, 03 May 2025 12:28:48 +0000
Message-ID: <386891.c2848606978@nixpkgs.nixlore.dev>
In-Reply-To: <386891@nixpkgs.nixlore.dev>
References: <386891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386891#issuecomment-2848606978
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR title is a bit misleading, as the PR doesn’t actually work with `sandbox = true`:

```
error: derivation '/nix/store/nk4q2g88p57n5z3vag6lphp5cr408i4x-sendme-0.25.0.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
