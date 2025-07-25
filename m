From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgproxy: 3.28.0 -> 3.29.1
Date: Fri, 25 Jul 2025 11:59:30 +0000
Message-ID: <423491.c3117522179@nixpkgs.nixlore.dev>
In-Reply-To: <423491@nixpkgs.nixlore.dev>
References: <423491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423491#issuecomment-3117522179
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423491`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16521112274

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- imgproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- imgproxy

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- imgproxy

---

Error logs: `x86_64-darwin`

imgproxy
<pre>            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
            net/http/httptest.NewUnstartedServer(...)
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:119
            net/http/httptest.NewServer({0x104b94360, 0xc000b2a940})
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
            github.com/imgproxy/imgproxy/v3.(*ProcessingHandlerTestSuite).TestSourceNetworkValidation(0xc000896b90)
            	/nix/build/nix-build-imgproxy-3.29.1.drv-7376-3001285870/source/processing_handler_test.go:219 +0xb1
            reflect.Value.call({0xc000589480?, 0xc00050da38?, 0x1012efb45?}, {0x103a06ca2, 0x4}, {0xc0000cff28, 0x1, 0x10450c6e0?})
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/reflect/value.go:584 +0xca6
            reflect.Value.Call({0xc000589480?, 0xc00050da38?, 0x106100130?}, {0xc0000cff28?, 0xf?, 0x0?})
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/reflect/value.go:368 +0xb9
            github.com/stretchr/testify/suite.Run.func1(0xc000ad7880)
            	/nix/build/nix-build-imgproxy-3.29.1.drv-7376-3001285870/source/vendor/github.com/stretchr/testify/suite/suite.go:202 +0x476
            testing.tRunner(0xc000ad7880, 0xc0004bc6c0)
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/testing/testing.go:1792 +0xf4
            created by testing.(*T).Run in goroutine 13
            	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/testing/testing.go:1851 +0x413
FAIL
FAIL	github.com/imgproxy/imgproxy/v3	25.042s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- imgproxy

---

Error logs: `aarch64-darwin`

imgproxy
<pre>            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xdc
            net/http/httptest.NewUnstartedServer(...)
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:119
            net/http/httptest.NewServer({0x108494f80, 0x14000ba6f80})
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x28
            github.com/imgproxy/imgproxy/v3.(*ProcessingHandlerTestSuite).TestSourceNetworkValidation(0x140008c5770)
            	/nix/build/nix-build-imgproxy-3.29.1.drv-43984-3118509141/source/processing_handler_test.go:219 +0xa0
            reflect.Value.call({0x140006a3a40?, 0x14000114930?, 0x14000ab0d68?}, {0x10730edf1, 0x4}, {0x14000ab0f20, 0x1, 0x107296db4?})
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/reflect/value.go:584 +0x978
            reflect.Value.Call({0x140006a3a40?, 0x14000114930?, 0x66a?}, {0x14000ab0f20?, 0x1099a55b8?, 0x10a421540?})
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/reflect/value.go:368 +0x94
            github.com/stretchr/testify/suite.Run.func1(0x14000b5fc00)
            	/nix/build/nix-build-imgproxy-3.29.1.drv-43984-3118509141/source/vendor/github.com/stretchr/testify/suite/suite.go:202 +0x394
            testing.tRunner(0x14000b5fc00, 0x14000778480)
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/testing/testing.go:1792 +0xe4
            created by testing.(*T).Run in goroutine 8
            	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/testing/testing.go:1851 +0x374
FAIL
FAIL	github.com/imgproxy/imgproxy/v3	0.513s
FAIL</pre>
