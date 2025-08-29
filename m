From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-swagger: fix tests
Date: Fri, 29 Aug 2025 18:18:25 +0000
Message-ID: <391551.c3237842322@nixpkgs.nixlore.dev>
In-Reply-To: <391551@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551#issuecomment-3237842322
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391551`
Commit: `b2e59b0910cac42697fa100f73a1374b283c42f6`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 4 packages failed to build:

- python312Packages.aiohttp-swagger
- python312Packages.aiohttp-swagger.dist
- python313Packages.aiohttp-swagger
- python313Packages.aiohttp-swagger.dist

---

Error logs: `x86_64-linux`

python312Packages.aiohttp-swagger
<pre>ERROR tests/test_openapi.py::test_wrong_method
ERROR tests/test_openapi.py::test_class_view
ERROR tests/test_openapi.py::test_data_defs
ERROR tests/test_openapi.py::test_sub_app
ERROR tests/test_swagger.py::test_ping
ERROR tests/test_swagger.py::test_swagger_ui
ERROR tests/test_swagger.py::test_swagger_ui3
ERROR tests/test_swagger.py::test_swagger_file_url
ERROR tests/test_swagger.py::test_partial_swagger_file
ERROR tests/test_swagger.py::test_custom_swagger
ERROR tests/test_swagger.py::test_swagger_home_decorator
ERROR tests/test_swagger.py::test_swagger_def_decorator
ERROR tests/test_swagger.py::test_swagger_info
ERROR tests/test_swagger.py::test_undocumented_fn
ERROR tests/test_swagger.py::test_wrong_method
ERROR tests/test_swagger.py::test_class_view_single_method
ERROR tests/test_swagger.py::test_class_view_multiple_methods
ERROR tests/test_swagger.py::test_data_defs
ERROR tests/test_swagger.py::test_sub_app
======================== 1 warning, 27 errors in 0.48s =========================</pre>

python313Packages.aiohttp-swagger
<pre>ERROR tests/test_openapi.py::test_wrong_method
ERROR tests/test_openapi.py::test_class_view
ERROR tests/test_openapi.py::test_data_defs
ERROR tests/test_openapi.py::test_sub_app
ERROR tests/test_swagger.py::test_ping
ERROR tests/test_swagger.py::test_swagger_ui
ERROR tests/test_swagger.py::test_swagger_ui3
ERROR tests/test_swagger.py::test_swagger_file_url
ERROR tests/test_swagger.py::test_partial_swagger_file
ERROR tests/test_swagger.py::test_custom_swagger
ERROR tests/test_swagger.py::test_swagger_home_decorator
ERROR tests/test_swagger.py::test_swagger_def_decorator
ERROR tests/test_swagger.py::test_swagger_info
ERROR tests/test_swagger.py::test_undocumented_fn
ERROR tests/test_swagger.py::test_wrong_method
ERROR tests/test_swagger.py::test_class_view_single_method
ERROR tests/test_swagger.py::test_class_view_multiple_methods
ERROR tests/test_swagger.py::test_data_defs
ERROR tests/test_swagger.py::test_sub_app
======================== 1 warning, 27 errors in 0.88s =========================</pre>
