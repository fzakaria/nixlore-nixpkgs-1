From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weektodo: init at 2.2.0
Date: Mon, 03 Feb 2025 11:33:52 +0000
Message-ID: <364730.c2630693057@nixpkgs.nixlore.dev>
In-Reply-To: <364730@nixpkgs.nixlore.dev>
References: <364730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364730#issuecomment-2630693057
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing
```rust
 INFO  Building app with electron-builder:
  • electron-builder  version=22.14.13 os=6.12.11
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=x64 electron=33.3.0 appOutDir=dist/linux-unpacked
  • copying Electron  source=/build/source/electron-dist destination=/build/source/dist/linux-unpacked
[Error: ENOENT: no such file or directory, rename '/build/source/dist/linux-unpacked/electron' -> '/build/source/dist/linux-unpacked/weektodo'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'rename',
  path: '/build/source/dist/linux-unpacked/electron',
  dest: '/build/source/dist/linux-unpacked/weektodo'
}
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
