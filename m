From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: 1.0.6 -> 1.1.0
Date: Fri, 04 Jul 2025 20:17:12 +0000
Message-ID: <422412.c3037185545@nixpkgs.nixlore.dev>
In-Reply-To: <422412@nixpkgs.nixlore.dev>
References: <422412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422412#issuecomment-3037185545
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422412`
Commit: `612960b52e89979ef075d92fef24cdf16ffd5cfa`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- goshs

---

Error logs: `x86_64-darwin`

goshs
<pre>ok  	github.com/patrickhener/goshs/sftpserver	3.028s
--- FAIL: TestMimeByExtension (0.01s)
    utils_test.go:62:
        	Error Trace:	/private/tmp/nix-build-goshs-1.1.0.drv-0/source/utils/utils_test.go:62
        	Error:      	Not equal:
        	            	expected: "text/javascript; charset=utf-8"
        	            	actual  : "application/javascript"

        	            	Diff:
        	            	--- Expected
        	            	+++ Actual
        	            	@@ -1 +1 @@
        	            	-text/javascript; charset=utf-8
        	            	+application/javascript
        	Test:       	TestMimeByExtension
        	Messages:   	failed on script.js
Hash: $2a$14$AeuK8Mw4Z5UoMXU5DKi2LOZ4Xx8URXmjmrJXuylGzH7AiURYF1nHG
FAIL
FAIL	github.com/patrickhener/goshs/utils	1.822s
FAIL</pre>
