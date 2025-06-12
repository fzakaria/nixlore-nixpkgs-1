From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Thu, 12 Jun 2025 21:08:00 +0000
Message-ID: <415265.c2968160475@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2968160475
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415265`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15620403937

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
<pre>    rdap_cmd::queries::GIVEN_domain_WHEN_query_THEN_success::case_3
    rdap_cmd::queries::GIVEN_domain_WHEN_query_THEN_success::case_4
    rdap_cmd::queries::GIVEN_domain_WHEN_search_domain_names_THEN_success
    rdap_cmd::queries::GIVEN_entity_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_idn_WHEN_query_a_label_THEN_success
    rdap_cmd::queries::GIVEN_nameserver_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_network_cidr_WHEN_query_THEN_success::case_1
    rdap_cmd::queries::GIVEN_network_cidr_WHEN_query_THEN_success::case_2
    rdap_cmd::queries::GIVEN_network_ip_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_tld_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_url_WHEN_query_THEN_success
    rdap_cmd::source::GIVEN_inr_query_WHEN_query_THEN_source_is_rir::case_1
    rdap_cmd::source::GIVEN_inr_query_WHEN_query_THEN_source_is_rir::case_2
    rdap_cmd::url::GIVEN_url_used_with_base_url_WHEN_query_THEN_success
    rdap_cmd::url::GIVEN_url_used_with_no_base_url_WHEN_query_THEN_success
    rdap_test_cmd::url::GIVEN_url_WHEN_test_THEN_success

test result: FAILED. 0 passed; 21 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p icann-rdap-cli --test integration`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- icann-rdap

---

Error logs: `aarch64-darwin`

icann-rdap
<pre>    rdap_cmd::queries::GIVEN_domain_WHEN_query_THEN_success::case_3
    rdap_cmd::queries::GIVEN_domain_WHEN_query_THEN_success::case_4
    rdap_cmd::queries::GIVEN_domain_WHEN_search_domain_names_THEN_success
    rdap_cmd::queries::GIVEN_entity_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_idn_WHEN_query_a_label_THEN_success
    rdap_cmd::queries::GIVEN_nameserver_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_network_cidr_WHEN_query_THEN_success::case_1
    rdap_cmd::queries::GIVEN_network_cidr_WHEN_query_THEN_success::case_2
    rdap_cmd::queries::GIVEN_network_ip_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_tld_WHEN_query_THEN_success
    rdap_cmd::queries::GIVEN_url_WHEN_query_THEN_success
    rdap_cmd::source::GIVEN_inr_query_WHEN_query_THEN_source_is_rir::case_1
    rdap_cmd::source::GIVEN_inr_query_WHEN_query_THEN_source_is_rir::case_2
    rdap_cmd::url::GIVEN_url_used_with_base_url_WHEN_query_THEN_success
    rdap_cmd::url::GIVEN_url_used_with_no_base_url_WHEN_query_THEN_success
    rdap_test_cmd::url::GIVEN_url_WHEN_test_THEN_success

test result: FAILED. 0 passed; 21 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p icann-rdap-cli --test integration`</pre>
