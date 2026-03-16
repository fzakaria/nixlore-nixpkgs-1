From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pebble: 2.10.1 -> 2.10.3
Date: Mon, 16 Mar 2026 13:59:51 +0000
Message-ID: <377514.c4067870062@nixpkgs.nixlore.dev>
In-Reply-To: <377514@nixpkgs.nixlore.dev>
References: <377514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377514#issuecomment-4067870062
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377514`
Commit: [`53d3d60b6369ddb2f089342e2e09f754de8c35be`](https://github.com/NixOS/nixpkgs/commit/53d3d60b6369ddb2f089342e2e09f754de8c35be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53d3d60b6369ddb2f089342e2e09f754de8c35be..pull/377514/head))
Merge: [`1219d23b748a80968f488f2990b1d3059df65591`](https://github.com/NixOS/nixpkgs/commit/1219d23b748a80968f488f2990b1d3059df65591)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23147136851

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pebble

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pebble

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pebble

---

Error logs: `x86_64-darwin`

pebble
<pre>        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/matching_record_missing_accounturi_returns_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/duplicate_unknown_parameter_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/invalid_value_character_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/wildcard_policy_mismatch_returns_unauthorized (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/unknown_tags_are_ignored (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/unknown_tag_with_empty_value_succeeds (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/missing_issuer-domain-name_record_is_ignored (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/empty_accounturi_value_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/letsencrypt/pebble/v2/va	0.694s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pebble

---

Error logs: `aarch64-darwin`

pebble
<pre>        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/duplicate_parameter_is_case-insensitive (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/only_matching_unauthorized_record_returns_unauthorized (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/duplicate_unknown_parameter_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/invalid_value_character_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/empty_accounturi_value_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/persistUntil_non_unix_timestamp_is_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/no_txt_records_found_returns_unauthorized (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
    --- FAIL: TestValidateDNSPersist01/only_matching_malformed_record_returns_malformed (0.00s)
        va_test.go:287: failed to bind UDP listener: listen udp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/letsencrypt/pebble/v2/va	0.016s
FAIL</pre>
