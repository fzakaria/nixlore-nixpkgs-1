From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Mon, 09 Jun 2025 18:39:22 +0000
Message-ID: <415265.c2956625685@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2956625685
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415265`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15541496421

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- icann-rdap

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- icann-rdap

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- icann-rdap

---

Error logs: `x86_64-darwin`

icann-rdap
<pre>
thread 'dirs::fcbs::test::GIVEN_fcbootstrap_with_dns_WHEN_get_domain_query_url_THEN_correct_url' panicked at icann-rdap-cli/src/dirs/fcbs.rs:120:22:
unable to init directories: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url stdout ----

thread 'dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url' panicked at icann-rdap-cli/src/dirs/fcbs.rs:120:22:
unable to init directories: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

failures:
    dirs::fcbs::test::GIVEN_fcbootstrap_with_autnum_WHEN_get_autnum_query_url_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_dns_WHEN_get_domain_query_url_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_ipv4_THEN_get_ipv4_query_urls_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_ipv6_THEN_get_ipv6_query_urls_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url

test result: FAILED. 8 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p icann-rdap-cli --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- icann-rdap

---

Error logs: `aarch64-darwin`

icann-rdap
<pre>
thread 'dirs::fcbs::test::GIVEN_fcbootstrap_with_ipv6_THEN_get_ipv6_query_urls_THEN_correct_url' panicked at icann-rdap-cli/src/dirs/fcbs.rs:120:22:
unable to init directories: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url stdout ----

thread 'dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url' panicked at icann-rdap-cli/src/dirs/fcbs.rs:120:22:
unable to init directories: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

failures:
    dirs::fcbs::test::GIVEN_fcbootstrap_with_autnum_WHEN_get_autnum_query_url_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_dns_WHEN_get_domain_query_url_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_ipv4_THEN_get_ipv4_query_urls_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_ipv6_THEN_get_ipv6_query_urls_THEN_correct_url
    dirs::fcbs::test::GIVEN_fcbootstrap_with_tag_THEN_get_entity_handle_query_urls_THEN_correct_url

test result: FAILED. 8 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p icann-rdap-cli --lib`</pre>
