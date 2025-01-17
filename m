From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mne-python: 1.8.0 -> 1.9.0; fix pname
Date: Fri, 17 Jan 2025 01:22:35 +0000
Message-ID: <370107.c2597237933@nixpkgs.nixlore.dev>
In-Reply-To: <370107@nixpkgs.nixlore.dev>
References: <370107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370107#issuecomment-2597237933
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370107`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mne-python
- python312Packages.mne-python.dist
- python313Packages.mne-python
- python313Packages.mne-python.dist

  :white_check_mark: 4 packages built:

- python312Packages.pymatreader
- python312Packages.pymatreader.dist
- python313Packages.pymatreader
- python313Packages.pymatreader.dist
```
mne> FAILED mne/commands/tests/test_commands.py::test_sys_info - FileNotFoundError: [Errno 2] No such file or directory: 'free'
mne> FAILED mne/utils/tests/test_config.py::test_sys_info_basic - FileNotFoundError: [Errno 2] No such file or directory: 'free'
mne> FAILED mne/utils/tests/test_config.py::test_sys_info_complete - FileNotFoundError: [Errno 2] No such file or directory: 'free'
mne> FAILED mne/utils/tests/test_config.py::test_sys_info_check_other - FileNotFoundError: [Errno 2] No such file or directory: 'free'
```
