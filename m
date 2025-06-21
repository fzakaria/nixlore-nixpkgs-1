From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Sat, 21 Jun 2025 21:38:43 +0000
Message-ID: <417877.c2993782531@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#issuecomment-2993782531
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#417877](https://github.com/NixOS/nixpkgs/pull/417877)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417877`

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/15799737052

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- git-team
- go-mockery
- go-mockery_2
- opencloud

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- git-team
- go-mockery
- go-mockery_2
- opencloud

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- go-mockery
- opencloud

  :white_check_mark: 2 packages built:

- git-team
- go-mockery_2

---

Error logs: `x86_64-darwin`

go-mockery
<pre>panic({0x964fa20?, 0xc0000a2620?})
	runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:119
net/http/httptest.NewServer({0x96d0bc0, 0xc0000d40c0})
	net/http/httptest/server.go:106 +0x25
github.com/vektra/mockery/v3/e2e/test_remote_templates.TestRemoteTemplates.func1(0xc000082fc0)
	github.com/vektra/mockery/v3/e2e/test_remote_templates/remote_templates_test.go:107 +0x33a
testing.tRunner(0xc000082fc0, 0xc0000acd00)
	testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 19
	testing/testing.go:1851 +0x413

=== FAIL: e2e/test_remote_templates TestRemoteTemplates (0.00s)

DONE 4 tests, 2 failures in 0.606s
task: Failed to run task "test.ci": exit status 1
</pre>

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.009 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.035s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- go-mockery
- opencloud

  :white_check_mark: 2 packages built:

- git-team
- go-mockery_2

---

Error logs: `aarch64-darwin`

go-mockery
<pre>panic({0x102cc9900?, 0x140000a2620?})
	runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102d4a840, 0x140000d40c0})
	net/http/httptest/server.go:106 +0x28
github.com/vektra/mockery/v3/e2e/test_remote_templates.TestRemoteTemplates.func1(0x14000082fc0)
	github.com/vektra/mockery/v3/e2e/test_remote_templates/remote_templates_test.go:107 +0x25c
testing.tRunner(0x14000082fc0, 0x140000acd00)
	testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 19
	testing/testing.go:1851 +0x374

=== FAIL: e2e/test_remote_templates TestRemoteTemplates (0.00s)

DONE 4 tests, 2 failures in 0.361s
task: Failed to run task "test.ci": exit status 1
</pre>

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.009 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.031s
FAIL</pre>
