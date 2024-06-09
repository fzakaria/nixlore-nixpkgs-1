From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.39 -> 1.2.42
Date: Sun, 09 Jun 2024 07:18:43 +0000
Message-ID: <317409.r2106095925@nixpkgs.nixlore.dev>
In-Reply-To: <317409@nixpkgs.nixlore.dev>
References: <317409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317409#pullrequestreview-2106095925
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
result/bin/rosa version --client
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x19 pc=0x10ed1c260]

goroutine 1 [running]:
github.com/openshift/rosa/cmd/version.(*RosaVersionOptions).BindAndValidate(0xc000f1fbe8?, {0xc?, 0x27?})
	github.com/openshift/rosa/cmd/version/options.go:59
github.com/openshift/rosa/cmd/version.NewRosaVersionCommand.RosaVersionRunner.func2({0x0?, 0x0?}, 0x0?, 0x0?, {0x0?, 0x0?, 0x0?})
	github.com/openshift/rosa/cmd/version/cmd.go:64 +0x45
github.com/openshift/rosa/cmd/version.NewRosaVersionCommand.DefaultRunner.func3(0xc000a37508, {0xc00006b9a0, 0x0, 0x1})
	github.com/openshift/rosa/pkg/rosa/runner.go:29 +0x10e
github.com/spf13/cobra.(*Command).execute(0xc000a37508, {0xc00006b980, 0x1, 0x1})
	github.com/spf13/cobra@v1.8.0/command.go:987 +0xab1
github.com/spf13/cobra.(*Command).ExecuteC(0x110976b60)
	github.com/spf13/cobra@v1.8.0/command.go:1115 +0x3ff
github.com/spf13/cobra.(*Command).Execute(...)
	github.com/spf13/cobra@v1.8.0/command.go:1039
main.main()
	github.com/openshift/rosa/cmd/rosa/main.go:113 +0x93
```
