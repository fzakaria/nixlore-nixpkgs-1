From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi-pytest: 2025.6.0 -> 2025.7
Date: Sat, 12 Jul 2025 09:23:25 +0000
Message-ID: <424522.c3064985461@nixpkgs.nixlore.dev>
In-Reply-To: <424522@nixpkgs.nixlore.dev>
References: <424522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424522#issuecomment-3064985461
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424522`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/16236556139

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.mpi-pytest
- python312Packages.mpi-pytest.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.mpi-pytest
- python313Packages.mpi-pytest.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.mpi-pytest
- python312Packages.mpi-pytest.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.mpi-pytest
- python313Packages.mpi-pytest.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.mpi-pytest
- python312Packages.mpi-pytest.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.mpi-pytest
- python313Packages.mpi-pytest.dist

---

Error logs: `aarch64-darwin`

python312Packages.mpi-pytest
<pre>file system, leaving your system in an unusable state.

We strongly suggest that you run prterun as a non-root user.

You can override this protection by adding the --allow-run-as-root
option to your command line.  However, we reiterate our strong advice
against doing so - please do so at your own risk.
--------------------------------------------------------------------------
=========================== short test summary info ============================
FAILED tests/test_parallel_assert.py::test_parallel_assert_all_tasks[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_all_tasks[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_participating_tasks_only[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_participating_tasks_only[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_legacy_parallel_assert[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_legacy_parallel_assert[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_no_args - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_int - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_list[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_list[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
========================= 10 failed, 5 passed in 0.69s =========================</pre>

python313Packages.mpi-pytest
<pre>file system, leaving your system in an unusable state.

We strongly suggest that you run prterun as a non-root user.

You can override this protection by adding the --allow-run-as-root
option to your command line.  However, we reiterate our strong advice
against doing so - please do so at your own risk.
--------------------------------------------------------------------------
=========================== short test summary info ============================
FAILED tests/test_parallel_assert.py::test_parallel_assert_all_tasks[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_all_tasks[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_participating_tasks_only[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_parallel_assert_participating_tasks_only[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_legacy_parallel_assert[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_assert.py::test_legacy_parallel_assert[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_no_args - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_int - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_list[nprocs=2] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
FAILED tests/test_parallel_marker.py::test_parallel_marker_with_list[nprocs=3] - subprocess.CalledProcessError: Command '['mpiexec', '--oversubscribe', '-n'...
========================= 10 failed, 5 passed in 0.73s =========================</pre>
