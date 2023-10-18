From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.48 -> 2.0.49
Date: Wed, 18 Oct 2023 17:31:04 +0000
Message-ID: <261400.c1769016137@nixpkgs.nixlore.dev>
In-Reply-To: <261400@nixpkgs.nixlore.dev>
References: <261400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261400#issuecomment-1769016137
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'd made some assumptions from the fact that this didn't build on my machine, and that I saw some deps changes in the upstream changelog.

```
this derivation will be built:
  /nix/store/pkzgdjjnkh8l9n5rll8da18hdd2crmzj-miniflux-2.0.49.drv
building '/nix/store/pkzgdjjnkh8l9n5rll8da18hdd2crmzj-miniflux-2.0.49.drv'...
unpacking sources
unpacking source archive /nix/store/6vfx9rzi9s92nrbfdkjzxp6jc38n0rcq-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Building subPackage .
internal/cli/cleanup_tasks.go:7:2: package log/slog is not in GOROOT (/nix/store/23wrmhyfnwjxc9cvy3lab9xj551ic53c-go-1.20.8/share/go/src/log/slog)
note: imported by a module that requires go 1.21
error: builder for '/nix/store/pkzgdjjnkh8l9n5rll8da18hdd2crmzj-miniflux-2.0.49.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/6vfx9rzi9s92nrbfdkjzxp6jc38n0rcq-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > Building subPackage .
       > internal/cli/cleanup_tasks.go:7:2: package log/slog is not in GOROOT (/nix/store/23wrmhyfnwjxc9cvy3lab9xj551ic53c-go-1.20.8/share/go/src/log/slog)
       > note: imported by a module that requires go 1.21
       For full logs, run 'nix-store -l /nix/store/pkzgdjjnkh8l9n5rll8da18hdd2crmzj-miniflux-2.0.49.drv'.
```
