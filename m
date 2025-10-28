From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Tue, 28 Oct 2025 22:25:57 +0000
Message-ID: <387986.c3458807735@nixpkgs.nixlore.dev>
In-Reply-To: <387986@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#issuecomment-3458807735
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 387986`
Commit: [`3ff9afad433d50fbd11025c313f57f48176d2159`](https://github.com/NixOS/nixpkgs/commit/3ff9afad433d50fbd11025c313f57f48176d2159) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ff9afad433d50fbd11025c313f57f48176d2159..pull/387986/head))
Merge: [`f8f718f4c118b664539d0df31d0c329a3e65571f`](https://github.com/NixOS/nixpkgs/commit/f8f718f4c118b664539d0df31d0c329a3e65571f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18890476779

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  :white_check_mark: 14 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

---

Error logs: `x86_64-darwin`

datalad
<pre>ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
=========== 4 xfailed, 3 warnings, 1010 errors in 411.60s (0:06:51) ============</pre>

python312Packages.datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
=========== 4 xfailed, 3 warnings, 1010 errors in 413.10s (0:06:53) ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

---

Error logs: `aarch64-darwin`

datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
=========== 4 xfailed, 3 warnings, 1010 errors in 340.42s (0:05:40) ============</pre>

python312Packages.datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
=========== 4 xfailed, 3 warnings, 1010 errors in 340.85s (0:05:40) ============</pre>
