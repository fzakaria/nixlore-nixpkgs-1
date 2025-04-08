From: "nobbele" <nobbele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-fetch: init at 2025.3.28
Date: Tue, 08 Apr 2025 22:48:27 +0000
Message-ID: <397217.c2787817363@nixpkgs.nixlore.dev>
In-Reply-To: <397217@nixpkgs.nixlore.dev>
References: <397217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397217#issuecomment-2787817363
X-GitHub-Login: nobbele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the binary gives me
```
Traceback (most recent call last):
  File "/nix/store/6fr6qp1cadp5jsllnprcjcn37sfjjc5i-python3.12-mcp-server-fetch-2025.3.28/bin/.mcp-server-fetch-wrapped", line 6, in <module>
    from mcp_server_fetch import main
  File "/nix/store/sq7a6i68hbzl7304qai50asw19wfdgif-python3.13-mcp-server-fetch-2025.3.28/lib/python3.13/site-packages/mcp_server_fetch/__init__.py", line 1, in <module>
    from .server import serve
  File "/nix/store/sq7a6i68hbzl7304qai50asw19wfdgif-python3.13-mcp-server-fetch-2025.3.28/lib/python3.13/site-packages/mcp_server_fetch/server.py", line 5, in <module>
    import readabilipy.simple_json
  File "/nix/store/dnvnmdw8vm1hhk0yrbgz19mmfpfna2w8-python3.13-readabilipy-0.3.0/lib/python3.13/site-packages/readabilipy/__init__.py", line 1, in <module>
    from .simple_json import simple_json_from_html_string
  File "/nix/store/dnvnmdw8vm1hhk0yrbgz19mmfpfna2w8-python3.13-readabilipy-0.3.0/lib/python3.13/site-packages/readabilipy/simple_json.py", line 10, in <module>
    from .simple_tree import simple_tree_from_html_string
  File "/nix/store/dnvnmdw8vm1hhk0yrbgz19mmfpfna2w8-python3.13-readabilipy-0.3.0/lib/python3.13/site-packages/readabilipy/simple_tree.py", line 3, in <module>
    from .simplifiers.html import consolidate_text, insert_paragraph_breaks, normalise_strings, process_special_elements, process_unknown_elements, recursively_prune_elements, remove_blacklist, remove_empty_strings_and_elements, remove_metadata, strip_attributes, structural_elements, unnest_paragraphs, unwrap_elements, wrap_bare_text
  File "/nix/store/dnvnmdw8vm1hhk0yrbgz19mmfpfna2w8-python3.13-readabilipy-0.3.0/lib/python3.13/site-packages/readabilipy/simplifiers/__init__.py", line 1, in <module>
    from .text import normalise_text, normalise_unicode, normalise_whitespace, strip_control_characters, strip_html_whitespace
  File "/nix/store/dnvnmdw8vm1hhk0yrbgz19mmfpfna2w8-python3.13-readabilipy-0.3.0/lib/python3.13/site-packages/readabilipy/simplifiers/text.py", line 3, in <module>
    import regex
  File "/nix/store/z9hc0d9s7arhmml6ilnz0zg67j3wynk0-python3.13-regex-2024.11.6/lib/python3.13/site-packages/regex/__init__.py", line 1, in <module>
    from .regex import *
  File "/nix/store/z9hc0d9s7arhmml6ilnz0zg67j3wynk0-python3.13-regex-2024.11.6/lib/python3.13/site-packages/regex/regex.py", line 417, in <module>
    import regex._regex_core as _regex_core
  File "/nix/store/z9hc0d9s7arhmml6ilnz0zg67j3wynk0-python3.13-regex-2024.11.6/lib/python3.13/site-packages/regex/_regex_core.py", line 21, in <module>
    import regex._regex as _regex
ModuleNotFoundError: No module named 'regex._regex'
```
