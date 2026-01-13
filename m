From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cocotb: Ensure the required dynamic libraries are stated
Date: Tue, 13 Jan 2026 22:53:23 +0000
Message-ID: <419599.c3746927314@nixpkgs.nixlore.dev>
In-Reply-To: <419599@nixpkgs.nixlore.dev>
References: <419599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419599#issuecomment-3746927314
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419599`
Commit: `794348a645f2fe34667e70f00f561b4f045c832a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.cocotb
- python314Packages.cocotb.dist

  :white_check_mark: 2 packages built:

- python313Packages.cocotb
- python313Packages.cocotb.dist

---

Error logs: `x86_64-linux`

python314Packages.cocotb
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.0.1
Including all tracked files automatically
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/build/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 42, in &lt;module&gt;
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: cocotb 2.0.1 only supports a maximum Python version of 3.13.
You can suppress this error by defining the environment variable COCOTB_IGNORE_PYTHON_REQUIRES
There is no guarantee this will work and no support will be provided.</pre>
