From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Fri, 13 Jun 2025 14:51:22 +0000
Message-ID: <415707.c2970649832@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#issuecomment-2970649832
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't known this argument

I ran

```sh
env --ignore-environment /nix/store/awvrkj6701axwsl959cddj40wd9xwyp7-gk-cli-3.0.8/bin/gk
```

I got

```txt
panic: interface conversion: log.Logger is nil, not *log.Entry

goroutine 1 [running]:
gkcli/internal/log.WithError({0x1622bc0?, 0xc0002dbcc0?})
	/home/runner/work/gkcli/gkcli/internal/log/logger.go:201 +0x199
gkcli/internal/gkio.GetInstallLocation()
	/home/runner/work/gkcli/gkcli/internal/gkio/gkdir.go:57 +0x53
gkcli/internal/gkio.GetGKCLIDir()
	/home/runner/work/gkcli/gkcli/internal/gkio/gkdir.go:19 +0x17
main.initLogger()
	/home/runner/work/gkcli/gkcli/cmd/main.go:91 +0x67
main.main()
	/home/runner/work/gkcli/gkcli/cmd/main.go:22 +0x31
```

I don't have `/home/runner` folder

I don't what could be the next step
