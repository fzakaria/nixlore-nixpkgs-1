From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: unpin torch
Date: Fri, 30 May 2025 07:18:23 +0000
Message-ID: <412227.c2921450780@nixpkgs.nixlore.dev>
In-Reply-To: <412227@nixpkgs.nixlore.dev>
References: <412227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412227#issuecomment-2921450780
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412227`
Commit: `ae818a13d55fed703969612087a9e84f4da3e1cb`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python313Packages.kserve
- python313Packages.kserve.dist

  :white_check_mark: 4 packages built:

- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python313Packages.kserve
- python313Packages.kserve.dist

  :white_check_mark: 4 packages built:

- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---

Error logs: `x86_64-linux`

python312Packages.kserve
<pre>The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_explain - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: 6099c07d6900333fb41c331a01000000
        pid: 6714
        name: SERVE_PROXY_ACTOR-90b9a6996dad9b167b39c67d313eeab182d846470a0d6f800d844cf4
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_infer - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: efc54fbf140abb33e599536301000000
        pid: 2154
        name: SERVE_PROXY_ACTOR-826751b8d96df0a9318dce8a76a87a4b9965949253b7543e198adc6c
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
============ 348 passed, 22 warnings, 8 errors in 259.27s (0:04:19) ============</pre>

python313Packages.kserve
<pre>The actor never ran - it was cancelled before it started running.
ERROR test/test_dataplane.py::TestDataPlane::test_server_readiness[TEST_RAY_SERVE_MODEL] - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: c12a5f1f3cf89f187a3c19cb01000000
        pid: 2615
        name: SERVE_PROXY_ACTOR-8f5506ca77363ac99350710b1f664e144f304fa2018335e5505226c3
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
ERROR test/test_dataplane.py::TestDataPlane::test_model_metadata[TEST_RAY_SERVE_MODEL] - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: c12a5f1f3cf89f187a3c19cb01000000
        pid: 2615
        name: SERVE_PROXY_ACTOR-8f5506ca77363ac99350710b1f664e144f304fa2018335e5505226c3
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
============ 347 passed, 22 warnings, 9 errors in 255.12s (0:04:15) ============</pre>

---

Error logs: `aarch64-linux`

python312Packages.kserve
<pre>        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code 1. The process receives a SIGTERM.
ERROR test/test_server.py::TestRayServer::test_health_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: aa2f28475082ed847dd1406801000000
        pid: 3843
        name: SERVE_PROXY_ACTOR-417f3a5e59726b52247e1236fdb4ec8a6a277bbfd4c313a1f983d7ba
        namespace: serve
        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly by a signal. SystemExit is raised (sys.exit is called). Exit code: 1. The process receives a SIGTERM.
The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_list_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: aaa21c5dc7658fe9a2d5f45701000000
        pid: 4544
        name: SERVE_PROXY_ACTOR-bf4805e25ca702d770f25c475c02d94d9ecac37cc5a14bcbda1e367d
        namespace: serve
        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code 1. The process receives a SIGTERM.
=========== 346 passed, 22 warnings, 10 errors in 165.59s (0:02:45) ============</pre>

python313Packages.kserve
<pre>An unexpected internal error occurred while the worker was executing a task.
ERROR test/test_dataplane.py::TestDataPlane::test_explain[TEST_RAY_SERVE_MODEL] - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: b7f1ccdce62c39ad27b74c5c01000000
        pid: 4362
        name: SERVE_PROXY_ACTOR-5a9bde3003bbd907dd3f6f998e913a9d19820ec1c79a7f404e757bbc
        namespace: serve
        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code None. Traceback (most recent call last):
  File "python/ray/_raylet.pyx", line 2300, in ray._raylet.task_execution_handler
  File "python/ray/_raylet.pyx", line 2157, in ray._raylet.execute_task_with_cancellation_handler
  File "/nix/store/mn9ff8sns4mljcwvk861yh30cyiajfn0-python3.13-ray-2.46.0/lib/python3.13/site-packages/ray/_private/function_manager.py", line 361, in get_execution_info
    self._wait_for_function(function_descriptor, job_id)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mn9ff8sns4mljcwvk861yh30cyiajfn0-python3.13-ray-2.46.0/lib/python3.13/site-packages/ray/_private/function_manager.py", line 433, in _wait_for_function
    assert self._worker.actor_id in self._worker.actors
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
An unexpected internal error occurred while the worker was executing a task.
=========== 346 passed, 22 warnings, 10 errors in 162.04s (0:02:42) ============</pre>
