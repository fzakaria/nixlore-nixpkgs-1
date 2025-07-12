From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.8
Date: Sat, 12 Jul 2025 08:39:31 +0000
Message-ID: <422258.c3064950272@nixpkgs.nixlore.dev>
In-Reply-To: <422258@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258#issuecomment-3064950272
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422258`
Commit: `96bbead009d3de0eac5ff7b394cc30c95b84d7fc`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- ansible-doctor
- ansible-doctor.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist

---

Error logs: `x86_64-linux`

python312Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /build/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = 'settings.py,settings.yaml,settings.toml' or INCLUDES_FOR_DYNACONF=['path.toml', 'folder/*']
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 133 warnings in 4.13s ==================</pre>

python313Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /build/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = 'settings.py,settings.yaml,settings.toml' or INCLUDES_FOR_DYNACONF=['path.toml', 'folder/*']
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 133 warnings in 4.25s ==================</pre>
