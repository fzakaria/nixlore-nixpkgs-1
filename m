From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.42.0 -> 1.44.0
Date: Tue, 08 Oct 2024 02:14:09 +0000
Message-ID: <346804.c2398517176@nixpkgs.nixlore.dev>
In-Reply-To: <346804@nixpkgs.nixlore.dev>
References: <346804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346804#issuecomment-2398517176
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be related to the new WASM support added in buf. Disable checks on Aarch64 for now. See #347207.

>     > created by github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout in goroutine 123
>     >  /build/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0xa0
>     > FAIL      github.com/bufbuild/buf/private/bufpkg/bufcheck 8.695s
