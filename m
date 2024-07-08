From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nali: fix cross compilaton and shell completion generation
Date: Mon, 08 Jul 2024 06:04:45 +0000
Message-ID: <325406.c2213097710@nixpkgs.nixlore.dev>
In-Reply-To: <325406@nixpkgs.nixlore.dev>
References: <325406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325406#issuecomment-2213097710
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
evaling implicit 'postInstall' string hook
panic: open /private/tmp/nix-build-nali-0.8.1.drv-0/Library/Application Support/nali/config.yaml: file exists

goroutine 1 [running]:
github.com/zu1k/nali/internal/config.ReadConfig({0xc00015e050, 0x48})
        github.com/zu1k/nali/internal/config/config.go:24 +0x6ed
main.main()
        github.com/zu1k/nali/main.go:13 +0x25
panic: open /private/tmp/nix-build-nali-0.8.1.drv-0/Library/Application Support/nali/config.yaml: file exists

goroutine 1 [running]:
github.com/zu1k/nali/internal/config.ReadConfig({0xc000028320, 0x48})
        github.com/zu1k/nali/internal/config/config.go:24 +0x6ed
main.main()
        github.com/zu1k/nali/main.go:13 +0x25
installShellCompletion: error: installed shell completion file `/nix/store/lqbknqwai5blmi8ywfqdcl1mgw4fka84-nali-0.8.1/share/bash-completion/completions/nali.bash' does not exist or has zero size
/nix/store/z6xrig32y1m1i3j7in3shya78y9agcp5-stdenv-darwin/setup: line 202: pop_var_context: head of shell_variables not a function context
```
