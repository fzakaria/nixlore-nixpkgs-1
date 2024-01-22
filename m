From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.20.2 -> 0.20.3
Date: Mon, 22 Jan 2024 14:07:23 +0000
Message-ID: <282844.c1904077608@nixpkgs.nixlore.dev>
In-Reply-To: <282844@nixpkgs.nixlore.dev>
References: <282844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282844#issuecomment-1904077608
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a nixpkgs running and so far I have 10 failures that seem unrelated
```
├─ ⏸ python3.11-spacy-transformers-1.3.4
┃    │  ┌─ ⚠ python3.11-flax-0.7.5 failed with exit code 1 after ⏱ 6s in pythonRuntimeD…
┃    ├─ ⏸ python3.11-dalle-mini-0.1.5
┃    │  ┌─ ⚠ python3.11-sudachidict-core-20230927 failed with exit code 1 after ⏱ 14s i…
┃    ├─ ⏸ python3.11-sudachipy-0.6.7
┃    ├─ ⚠ tts-0.20.2 failed with exit code 1 after ⏱ 8s in pythonRuntimeDepsCheckHook
┃    ├─ ⏵ python3.11-shap-0.43.0 (pytestCheckPhase) ⏱ 1h28m26s
┃    ├─ ⚠ rclip-1.7.6 failed with exit code 1 after ⏱ 0s in pythonRuntimeDepsCheckHook
┃    ├─ ⚠ python3.11-libretranslate-1.5.2 failed with exit code 1 after ⏱ 1s in patchPh…
┃    ├─ ⚠ wyoming-faster-whisper-1.0.2 failed with exit code 1 after ⏱ 3s in pythonRunt…
┃    ├─ ⚠ khoj-1.0.1 failed with exit code 1 after ⏱ 3s in pythonRuntimeDepsCheckHook
┃    ├─ ⚠ python3.11-cleanlab-2.5.0 failed with exit code 2 after ⏱ 30s in pytestCheckP
```
the runtimedepscheck is failures because of multiple outdated depedencies.

my review appears to be stuck on shap pytestCheckPhase.
