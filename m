From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Sat, 28 Jun 2025 08:09:54 +0000
Message-ID: <420437.c3015089639@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#issuecomment-3015089639
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420437`
Commit: `abddf7a48e958f727959c53704fe85c828d5c167`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.wacz
- python312Packages.wacz.dist

  :white_check_mark: 16 packages built:

- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.cdxj-indexer
- python312Packages.cdxj-indexer.dist
- python312Packages.ezodf
- python312Packages.ezodf.dist
- python312Packages.py3amf
- python312Packages.py3amf.dist
- python313Packages.ezodf
- python313Packages.ezodf.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.py3amf
- python313Packages.py3amf.dist

---

Error logs: `x86_64-linux`

python312Packages.frictionless
<pre>frictionless/package/__spec__/test_profile.py::test_package_profiles_from_descriptor_standards_v1
frictionless/package/__spec__/test_security.py::test_package_external_profile_invalid_local_from_descriptor_unsafe_trusted
  /build/source/frictionless/metadata/metadata.py:375: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    for error in validator.iter_errors(descriptor):  # type: ignore

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/console/commands/__spec__/test_describe.py::test_console_describe_extract_dialect_sheet_option - frictionless.exception.FrictionlessException: [error] Please install "frict...
FAILED frictionless/console/commands/__spec__/test_extract.py::test_console_extract_dialect_sheet_option - frictionless.exception.FrictionlessException: [error] Please install "frict...
FAILED frictionless/console/commands/__spec__/test_extract.py::test_console_extract_valid_rows_extract_dialect_sheet_option - assert 1 == 0
FAILED frictionless/console/commands/__spec__/test_extract.py::test_console_extract_invalid_rows_extract_dialect_sheet_option - assert 1 == 0
FAILED frictionless/resource/__spec__/test_datatype.py::test_resource_datatype_package_with_packagify[data/table.xlsx] - frictionless.exception.FrictionlessException: [format-error] The data sourc...
FAILED frictionless/resource/__spec__/test_describe.py::test_resource_describe_schema_xlsx_file_with_boolean_column_issue_203 - frictionless.exception.FrictionlessException: [format-error] The data sourc...
FAILED frictionless/resource/__spec__/test_format.py::test_resource_format_xls - frictionless.exception.FrictionlessException: [error] Please install "frict...
FAILED frictionless/resource/__spec__/test_format.py::test_resource_format_xlsx - frictionless.exception.FrictionlessException: [format-error] The data sourc...
FAILED frictionless/resource/__spec__/test_validate.py::test_resource_validate_table_is_invalid_issue_312 - AssertionError: assert [[None, None, 'format-error']] == [[None, 3, 'b... '...
FAILED frictionless/resource/__spec__/test_validate.py::test_resource_validate_resource_header_row_has_first_number_issue_870 - assert False
FAILED frictionless/resources/__spec__/table/test_dialect.py::test_resource_dialect_header_xlsx_multiline - frictionless.exception.FrictionlessException: [format-error] The data sourc...
FAILED frictionless/resources/__spec__/table/test_general.py::test_resource_skip_rows_non_string_cell_issue_320 - frictionless.exception.FrictionlessException: [format-error] The data sourc...
= 12 failed, 1683 passed, 281 skipped, 28 deselected, 4 warnings in 64.14s (0:01:04) =</pre>
