From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.131.0 -> 1.132.0
Date: Thu, 19 Jun 2025 00:49:52 +0000
Message-ID: <417990.c2986164709@nixpkgs.nixlore.dev>
In-Reply-To: <417990@nixpkgs.nixlore.dev>
References: <417990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417990#issuecomment-2986164709
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417990`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/15746561624

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 13 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 13 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 8 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

Error logs: `x86_64-darwin`

matrix-synapse-plugins.matrix-synapse-ldap3
<pre>  /nix/store/jkrw8sx1wdfbirq3ic2dy3qiqnm765nh-matrix-synapse-1.132.0/lib/python3.13/site-packages/synapse/http/connectproxyclient.py:258: DeprecationWarning: twisted.web.http.HTTPClient was deprecated in Twisted 24.7.0: Use twisted.web.client.Agent instead.
    class HTTPConnectSetupClient(http.HTTPClient):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_single_email - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_no_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_unknown_user - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_correct_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_incorrect_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_unknown_user_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
======================= 14 failed, 8 warnings in 11.45s ========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 8 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

Error logs: `aarch64-darwin`

matrix-synapse-plugins.matrix-synapse-ldap3
<pre>  /nix/store/r3k589dcx7fb0qxczg07qhss8av2wgrr-matrix-synapse-1.132.0/lib/python3.13/site-packages/synapse/http/connectproxyclient.py:258: DeprecationWarning: twisted.web.http.HTTPClient was deprecated in Twisted 24.7.0: Use twisted.web.client.Agent instead.
    class HTTPConnectSetupClient(http.HTTPClient):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_single_email - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_no_pwd - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_unknown_user - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_correct_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_incorrect_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_unknown_user_search_mode - twisted.internet.error.CannotListenError: Couldn't listen on any:0: [Errno ...
======================== 14 failed, 8 warnings in 1.62s ========================</pre>
