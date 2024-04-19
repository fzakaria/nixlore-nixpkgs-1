From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: <name>.enable has no effect
Date: Fri, 19 Apr 2024 12:44:21 +0000
Message-ID: <305304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305304
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config doesn't seem to be guarded on the `enable` option. :)

## Expected behavior:

If `services.github-runner.foo.enable = false`, then that github-runner shouldn't be enabled

## Actual behavior:

The runner is enabled regardless of the `enable` setting.

/cc @veehaitch @newAM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305304
