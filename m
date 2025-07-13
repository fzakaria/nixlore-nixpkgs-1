From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexicon: 3.16.1 -> 3.17.0
Date: Sun, 13 Jul 2025 12:04:41 +0000
Message-ID: <269748.c3067007008@nixpkgs.nixlore.dev>
In-Reply-To: <269748@nixpkgs.nixlore.dev>
References: <269748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269748#issuecomment-3067007008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 269748`
Commit: `0865dc9d9746f7c8d16b006a36fcb772f86ecdbc`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- certbot-full
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist

  :white_check_mark: 4 packages built:

- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- python312Packages.dns-lexicon
- python312Packages.dns-lexicon.dist

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- certbot-full
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist

  :white_check_mark: 4 packages built:

- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- python312Packages.dns-lexicon
- python312Packages.dns-lexicon.dist

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- certbot-full
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist

  :white_check_mark: 4 packages built:

- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- python312Packages.dns-lexicon
- python312Packages.dns-lexicon.dist

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- certbot-full
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist

  :white_check_mark: 4 packages built:

- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- python312Packages.dns-lexicon
- python312Packages.dns-lexicon.dist

---

Error logs: `x86_64-linux`

python312Packages.certbot-dns-ovh
<pre>                with Client(self._build_lexicon_config(domain_name)):
                    return domain_name
            except HTTPError as e:
                result1 = self._handle_http_error(e, domain_name)

                if result1:
                    raise result1
            except Exception as e:  # pylint: disable=broad-except
                result2 = self._handle_general_error(e, domain_name)

                if result2:
>                   raise result2  # pylint: disable=raising-bad-type
E                   certbot.errors.PluginError: Unexpected error determining zone identifier for example.com: 'NoneType' object is not callable

/nix/store/lhzzhxzlf35hq15hw6pr5i47gr9g6jlv-python3.12-certbot-4.0.0/lib/python3.12/site-packages/certbot/plugins/dns_common_lexicon.py:261: PluginError
=========================== short test summary info ============================
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_cleanup_success - AssertionError: Expected 'Client' to have been called.
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_with_one_domain_resolution_failure_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
========================= 3 failed, 13 passed in 3.21s =========================</pre>

---

Error logs: `aarch64-linux`

python312Packages.certbot-dns-ovh
<pre>                with Client(self._build_lexicon_config(domain_name)):
                    return domain_name
            except HTTPError as e:
                result1 = self._handle_http_error(e, domain_name)

                if result1:
                    raise result1
            except Exception as e:  # pylint: disable=broad-except
                result2 = self._handle_general_error(e, domain_name)

                if result2:
>                   raise result2  # pylint: disable=raising-bad-type
E                   certbot.errors.PluginError: Unexpected error determining zone identifier for example.com: 'NoneType' object is not callable

/nix/store/n1r3mv5r292c9f6i5yv7klcdl770hrg9-python3.12-certbot-4.0.0/lib/python3.12/site-packages/certbot/plugins/dns_common_lexicon.py:261: PluginError
=========================== short test summary info ============================
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_cleanup_success - AssertionError: Expected 'Client' to have been called.
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_with_one_domain_resolution_failure_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
========================= 3 failed, 13 passed in 0.51s =========================</pre>

---

Error logs: `x86_64-darwin`

python312Packages.certbot-dns-ovh
<pre>                with Client(self._build_lexicon_config(domain_name)):
                    return domain_name
            except HTTPError as e:
                result1 = self._handle_http_error(e, domain_name)

                if result1:
                    raise result1
            except Exception as e:  # pylint: disable=broad-except
                result2 = self._handle_general_error(e, domain_name)

                if result2:
>                   raise result2  # pylint: disable=raising-bad-type
E                   certbot.errors.PluginError: Unexpected error determining zone identifier for example.com: 'NoneType' object is not callable

/nix/store/wixfrl5y2j4ma3slr2wss35kbh5cay1y-python3.12-certbot-4.0.0/lib/python3.12/site-packages/certbot/plugins/dns_common_lexicon.py:261: PluginError
=========================== short test summary info ============================
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_cleanup_success - AssertionError: Expected 'Client' to have been called.
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_with_one_domain_resolution_failure_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
========================= 3 failed, 13 passed in 3.25s =========================</pre>

---

Error logs: `aarch64-darwin`

python312Packages.certbot-dns-ovh
<pre>                with Client(self._build_lexicon_config(domain_name)):
                    return domain_name
            except HTTPError as e:
                result1 = self._handle_http_error(e, domain_name)

                if result1:
                    raise result1
            except Exception as e:  # pylint: disable=broad-except
                result2 = self._handle_general_error(e, domain_name)

                if result2:
>                   raise result2  # pylint: disable=raising-bad-type
E                   certbot.errors.PluginError: Unexpected error determining zone identifier for example.com: 'NoneType' object is not callable

/nix/store/689gk5h6vdq4sdjbl743nj1lyjki2ria-python3.12-certbot-4.0.0/lib/python3.12/site-packages/certbot/plugins/dns_common_lexicon.py:261: PluginError
=========================== short test summary info ============================
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_cleanup_success - AssertionError: Expected 'Client' to have been called.
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
FAILED certbot_dns_ovh/_internal/tests/dns_ovh_test.py::AuthenticatorTest::test_perform_with_one_domain_resolution_failure_succeed - certbot.errors.PluginError: Unexpected error determining zone identifier fo...
========================= 3 failed, 13 passed in 0.81s =========================</pre>

---

nvm, still breaks certbot.
