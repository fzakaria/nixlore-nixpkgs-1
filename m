From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Fri, 14 Nov 2025 09:11:07 +0000
Message-ID: <413335.c3531716576@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#issuecomment-3531716576
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413335`
Commit: [`5ff6cabf0921198eda6ee5df9de274e258a13543`](https://github.com/NixOS/nixpkgs/commit/5ff6cabf0921198eda6ee5df9de274e258a13543) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ff6cabf0921198eda6ee5df9de274e258a13543..pull/413335/head))
Merge: [`f55c76ef85fab1e332357609d051af0da5e9dd10`](https://github.com/NixOS/nixpkgs/commit/f55c76ef85fab1e332357609d051af0da5e9dd10)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19359293260

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python312Packages.django-agnocomplete
- python312Packages.django-agnocomplete.dist
- python312Packages.django-probes
- python312Packages.django-probes.dist
- python313Packages.django-agnocomplete
- python313Packages.django-agnocomplete.dist
- python313Packages.django-probes
- python313Packages.django-probes.dist
- umap
- umap.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python312Packages.django-agnocomplete
- python312Packages.django-agnocomplete.dist
- python312Packages.django-probes
- python312Packages.django-probes.dist
- python313Packages.django-agnocomplete
- python313Packages.django-agnocomplete.dist
- python313Packages.django-probes
- python313Packages.django-probes.dist
- umap
- umap.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.django-agnocomplete
- python312Packages.django-agnocomplete.dist
- python313Packages.django-agnocomplete
- python313Packages.django-agnocomplete.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-probes
- python312Packages.django-probes.dist
- python313Packages.django-probes
- python313Packages.django-probes.dist

---

Error logs: `x86_64-darwin`

python312Packages.django-agnocomplete
<pre>ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyHeadersAuthTest::test_search_headers_wrong_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyTimeoutTest::test_timeout - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method_value_not_found - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_selected - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaListTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertComplexTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_query_args - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_headers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::HTTPErrorHandlingTest::test_wrong_auth_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimplePostTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search_extra - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSkipItemTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================ 163 passed, 2 deselected, 29 errors in 17.52s =================</pre>

python313Packages.django-agnocomplete
<pre>ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyHeadersAuthTest::test_search_headers_wrong_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyTimeoutTest::test_timeout - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method_value_not_found - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_selected - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaListTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertComplexTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_query_args - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_headers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::HTTPErrorHandlingTest::test_wrong_auth_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimplePostTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search_extra - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSkipItemTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================ 163 passed, 2 deselected, 29 errors in 16.00s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.django-agnocomplete
- python312Packages.django-agnocomplete.dist
- python313Packages.django-agnocomplete
- python313Packages.django-agnocomplete.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-probes
- python312Packages.django-probes.dist
- python313Packages.django-probes
- python313Packages.django-probes.dist

---

Error logs: `aarch64-darwin`

python312Packages.django-agnocomplete
<pre>ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyHeadersAuthTest::test_search_headers_wrong_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyTimeoutTest::test_timeout - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method_value_not_found - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_selected - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaListTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertComplexTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_query_args - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_headers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::HTTPErrorHandlingTest::test_wrong_auth_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimplePostTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search_extra - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSkipItemTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================= 163 passed, 2 deselected, 29 errors in 3.88s =================</pre>

python313Packages.django-agnocomplete
<pre>ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyHeadersAuthTest::test_search_headers_wrong_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_errors.py::ErrorHandlingURLProxyTimeoutTest::test_timeout - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_fields.py::FieldUrlProxyTest::test_clean_method_value_not_found - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleTest::test_selected - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertSchemaListTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlConvertComplexTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_query_args - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimpleAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_headers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlHeadersAuthTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::HTTPErrorHandlingTest::test_wrong_auth_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSimplePostTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlWithExtraTest::test_search_extra - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR demo/tests/test_url_proxy.py::AutocompleteUrlSkipItemTest::test_search - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================= 163 passed, 2 deselected, 29 errors in 4.27s =================</pre>
