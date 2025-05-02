From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Fri, 02 May 2025 17:52:16 +0000
Message-ID: <403529.c2847779798@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#issuecomment-2847779798
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
python3.13-essentials-openapi> ======================== 138 passed, 19 errors in 2.03s ========================
error: builder for '/nix/store/09dhdiyfir7r8vc0lahbg0pxfz89x29p-python3.13-essentials-openapi-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > >           raise TypeError("The server process did not start!")
       > E           TypeError: The server process did not start!
       >
       > tests/serverfixtures.py:33: TypeError
       > =========================== short test summary info ============================
       > ERROR tests/test_cli.py::test_fetch_json - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_fetch_yaml - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_failed_request - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_failed_request_wrong_url - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_generate_docs_command_from_url - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_generate_docs_command_invalid_source - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_mkdocs_docs[http://127.0.0.1:44777/example1-openapi.json] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_mkdocs_docs[http://127.0.0.1:44777/example1-openapi.yaml] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_mkdocs_docs[tests/res/example1-openapi.json] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_mkdocs_docs[tests/res/example1-openapi.yaml] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plantuml_schema_docs[http://127.0.0.1:44777/example1-openapi.json] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plantuml_schema_docs[http://127.0.0.1:44777/example1-openapi.yaml] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plantuml_schema_docs[tests/res/example1-openapi.json] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plantuml_schema_docs[tests/res/example1-openapi.yaml] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plantuml_api_docs[tests/res/example1-openapi.yaml] - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_gen_plain_markdown_docs - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_main_command_list_styles - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_read_from_url_invalid_source - TypeError: The server process did not start!
       > ERROR tests/test_cli.py::test_read_from_source_invalid_source - TypeError: The server process did not start!
       > ======================== 138 passed, 19 errors in 2.03s ========================
```
