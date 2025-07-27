From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] storj-uplink: 1.131.7 -> 1.133.5
Date: Sun, 27 Jul 2025 10:19:41 +0000
Message-ID: <425295.c3124286994@nixpkgs.nixlore.dev>
In-Reply-To: <425295@nixpkgs.nixlore.dev>
References: <425295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425295#issuecomment-3124286994
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425295`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16550007434

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- storj-uplink

---

Error logs: `x86_64-darwin`

storj-uplink
<pre>        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestAccessRegister_FreeTierCredentialsExpiration
--- FAIL: TestAccessSetup_FreeTierCredentialsExpiration (0.00s)
    cmd_share_test.go:283:
        	Error Trace:	/nix/build/nix-build-storj-uplink-1.133.5.drv-18417-2780961131/source/cmd/uplink/cmd_share_test.go:283
        	            				/nix/build/nix-build-storj-uplink-1.133.5.drv-18417-2780961131/source/cmd/uplink/cmd_access_setup_test.go:21
        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestAccessSetup_FreeTierCredentialsExpiration
--- FAIL: TestShare (0.01s)
    cmd_share_test.go:283:
        	Error Trace:	/nix/build/nix-build-storj-uplink-1.133.5.drv-18417-2780961131/source/cmd/uplink/cmd_share_test.go:283
        	            				/nix/build/nix-build-storj-uplink-1.133.5.drv-18417-2780961131/source/cmd/uplink/cmd_share_test.go:179
        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestShare
FAIL
FAIL	storj.io/storj/cmd/uplink	0.713s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- storj-uplink

---

Error logs: `aarch64-darwin`

storj-uplink
<pre>        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestAccessRegister_FreeTierCredentialsExpiration
--- FAIL: TestAccessSetup_FreeTierCredentialsExpiration (0.00s)
    cmd_share_test.go:283:
        	Error Trace:	/nix/build/nix-build-storj-uplink-1.133.5.drv-12494-3669313623/source/cmd/uplink/cmd_share_test.go:283
        	            				/nix/build/nix-build-storj-uplink-1.133.5.drv-12494-3669313623/source/cmd/uplink/cmd_access_setup_test.go:21
        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestAccessSetup_FreeTierCredentialsExpiration
--- FAIL: TestShare (0.00s)
    cmd_share_test.go:283:
        	Error Trace:	/nix/build/nix-build-storj-uplink-1.133.5.drv-12494-3669313623/source/cmd/uplink/cmd_share_test.go:283
        	            				/nix/build/nix-build-storj-uplink-1.133.5.drv-12494-3669313623/source/cmd/uplink/cmd_share_test.go:179
        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestShare
FAIL
FAIL	storj.io/storj/cmd/uplink	0.025s
FAIL</pre>
