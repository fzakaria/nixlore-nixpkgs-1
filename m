From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-genai: 1.20.0 -> 1.25.0
Date: Wed, 16 Jul 2025 15:58:23 +0000
Message-ID: <425455.c3079263100@nixpkgs.nixlore.dev>
In-Reply-To: <425455@nixpkgs.nixlore.dev>
References: <425455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425455#issuecomment-3079263100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425455`
Commit: `bc48894922153837e079950e88a5e0b471c1ce70`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- newelle
- python312Packages.google-genai
- python312Packages.google-genai.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist

  :white_check_mark: 1 package built:

- home-assistant-component-tests.google_generative_ai_conversation

---

Error logs: `aarch64-linux`

python312Packages.google-genai
<pre>copying build/lib/google/genai/version.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/chats.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/models.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/batches.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_base_url.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_automatic_function_calling_util.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_transformers.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_tokens_converters.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_live_converters.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_api_client.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_common.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_replay_api_client.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/_mcp_utils.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/types.py -> build/bdist.linux-aarch64/wheel/./google/genai
copying build/lib/google/genai/pagers.py -> build/bdist.linux-aarch64/wheel/./google/genai
running install_egg_info
Copying google_genai.egg-info to build/bdist.linux-aarch64/wheel/./google_genai-1.25.0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-aarch64/wheel/google_genai-1.25.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-fs5udpzy/go</pre>

python313Packages.google-genai
<pre>adding 'google/genai/tunings.py'
adding 'google/genai/types.py'
adding 'google/genai/version.py'
adding 'google_genai-1.25.0.dist-info/licenses/LICENSE'
adding 'google_genai-1.25.0.dist-info/METADATA'
adding 'google_genai-1.25.0.dist-info/WHEEL'
adding 'google_genai-1.25.0.dist-info/top_level.txt'
adding 'google_genai-1.25.0.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built google_genai-1.25.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/google_genai-1.25.0...OK
Repacking wheel as ./google_genai-1.25.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for google_genai-1.25.0-py3-none-any.whl
  - tenacity<9.0.0,>=8.2.3 not satisfied by version 9.1.2</pre>
